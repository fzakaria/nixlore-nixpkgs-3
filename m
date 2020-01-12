From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.78.0 -> 1.79.0
Date: Sun, 12 Jan 2020 04:05:44 +0000
Message-ID: <77134.c573380083@nixpkgs.nixlore.dev>
In-Reply-To: <77134@nixpkgs.nixlore.dev>
References: <77134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77134#issuecomment-573380083
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` output:
```
error: build of '/nix/store/4vk594av9y6ggzpwi0vf6lzv9d0l3jka-python3.7-django-extensions-2.2.5.drv' failed: builder for '/nix/store/4vk594av9y6ggzpwi0vf6lzv9d0l3jka-python3.7-django-extensions-2.2.5.drv' failed with exit code 1
builder for '/nix/store/4vk594av9y6ggzpwi0vf6lzv9d0l3jka-python3.7-django-extensions-2.2.5.drv' failed with exit code 1; last 10 log lines:
  django_extensions/utils/__init__.py                                       0      0   100%
  django_extensions/utils/deprecation.py                                    4      0   100%
  django_extensions/utils/dia2django.py                                   143    129    10%
  django_extensions/validators.py                                          72     21    71%
  -----------------------------------------------------------------------------------------
  TOTAL                                                                  7035   2316    67%
  Coverage HTML written to dir htmlcov
  
  =========== 1 failed, 435 passed, 26 skipped, 62 warnings in 13.99s ============
  builder for '/nix/store/4vk594av9y6ggzpwi0vf6lzv9d0l3jka-python3.7-django-extensions-2.2.5.drv' failed with exit code 1
error: build of '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed: builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1
builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1; last 10 log lines:
    File "<__array_function__ internals>", line 6, in linspace
    File "/nix/store/9jl7rqxx2x5y8x2nv5h6zi93x6aw97v7-python3.7-numpy-1.18.0/lib/python3.7/site-packages/numpy/core/function_base.py", line 121, in linspace
      .format(type(num)))
  TypeError: object of type <class 'float'> cannot be safely interpreted as an integer.
  
  ----------------------------------------------------------------------
  Ran 5522 tests in 7.452s
  
  FAILED (errors=2)
  builder for '/nix/store/vsadprs0dwclbfpljjbz0qxv5if0667p-python3.7-numexpr-2.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/r6h7dax13cwn9aknhcccj4f94ym257nc-python3.7-tables-3.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3fw21q0g56a9pcvd6cj9w91knxbyk19k-python3.7-pandas-0.25.3.drv': 2 dependencies couldn't be built
waiting for locks or build slots...
cannot build derivation '/nix/store/39lszsvh6z48pqwh8k5kanb3zi1qmf15-python3-3.7.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vq806jmgnx4pvf8r2m2mzb1xkfyqwhx8-python3-3.7.6-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s6rbbq8z9cgllnd5ib5pzybagbbsjggx-paperless-2.7.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/b6f7gpbrrpv8jj8g5zalmbaca7g643p5-python3.8-paperwork-backend-1.2.4.drv' failed: builder for '/nix/store/b6f7gpbrrpv8jj8g5zalmbaca7g643p5-python3.8-paperwork-backend-1.2.4.drv' failed with exit code 1
builder for '/nix/store/b6f7gpbrrpv8jj8g5zalmbaca7g643p5-python3.8-paperwork-backend-1.2.4.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/xws3kmarg9v56b494sm6rpk0fzvsj9kz-python3.8-paperwork-backend-1.2.4/bin/.paperwork-shell-wrapped", line 9, in <module>
      sys.exit(main())
    File "/nix/store/xws3kmarg9v56b494sm6rpk0fzvsj9kz-python3.8-paperwork-backend-1.2.4/lib/python3.8/site-packages/paperwork_backend/shell_cmd.py", line 214, in main
      sys.exit(COMMANDS[args.cmd](*args.cmd_args))
    File "/nix/store/xws3kmarg9v56b494sm6rpk0fzvsj9kz-python3.8-paperwork-backend-1.2.4/lib/python3.8/site-packages/paperwork_backend/shell_cmd.py", line 139, in chkdeps
      distribution = get_distribution()
    File "/nix/store/xws3kmarg9v56b494sm6rpk0fzvsj9kz-python3.8-paperwork-backend-1.2.4/lib/python3.8/site-packages/paperwork_backend/shell_cmd.py", line 62, in get_distribution
      distribution = platform.dist()
  AttributeError: module 'platform' has no attribute 'dist'
  builder for '/nix/store/b6f7gpbrrpv8jj8g5zalmbaca7g643p5-python3.8-paperwork-backend-1.2.4.drv' failed with exit code 1
cannot build derivation '/nix/store/n1qshyqcw5fjqjv1wd42ll5900jqrk5m-paperwork-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0bqrd1mnyj4skbmif00kf01xwgl1xnjg-env.drv': 3 dependencies couldn't be built
[35 built (3 failed), 546 copied (7073.1 MiB), 1473.0 MiB DL]
error: build of '/nix/store/0bqrd1mnyj4skbmif00kf01xwgl1xnjg-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77134
1 package marked as broken and skipped:
invoice2data

3 package failed to build:
paperless paperwork python38Packages.paperwork-backend

24 package built:
ccextractor fmbt gImageReader gscan2pdf jbig2enc k2pdfopt leptonica ocrmypdf pdfsandwich python27Packages.pytesseract python27Packages.tesserocr python37Packages.paperwork-backend python37Packages.pyocr python37Packages.pytesseract python37Packages.tesserocr python38Packages.pyocr python38Packages.pytesseract python38Packages.tesserocr qt-box-editor ripgrep-all tesseract tesseract4 utsushi vobsub2srt
```
