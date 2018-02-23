From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix gcc 7.3 support
Date: Fri, 23 Feb 2018 22:11:21 +0000
Message-ID: <35420.c368153235@nixpkgs.nixlore.dev>
In-Reply-To: <35420@nixpkgs.nixlore.dev>
References: <35420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35420#issuecomment-368153235
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, both of my machines failed `nox-review`
```
make[1]: *** [/tmp/nix-build-libreoffice-5.3.6.1.drv-0/libreoffice-5.3.6.1/postprocess/CustomTarget_images.mk:37: /tmp/nix-build-libreoffice-5.3.6.1.drv-0/libreoffice-5.3.6.1/workdir/CustomTarget/postprocess/images/images_breeze_dark.zip] Error 5
make: *** [Makefile:267: build] Error 2
note: build failure may have been caused by lack of free disk space
builder for ‘/nix/store/lzbk658mdq61cndrmqrzmqyc6mj273aa-libreoffice-5.3.6.1.drv’ failed with exit code 2
error: build of ‘/nix/store/lzbk658mdq61cndrmqrzmqyc6mj273aa-libreoffice-5.3.6.1.drv’ failed
```
Not sure what is the cause of the failure.
