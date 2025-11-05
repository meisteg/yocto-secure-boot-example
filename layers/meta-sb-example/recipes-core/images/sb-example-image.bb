require recipes-core/images/secure-core-image.bb

# Put your required packages here, such as:
IMAGE_INSTALL:append = " bmaptool"
IMAGE_INSTALL:append = " inetutils-ifconfig"
