From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 17:47:58 +0000
Message-ID: <44086.c441732026@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441732026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=82ca79d9-bc6e-4bfc-b7d9-6a4cb71e1c2e)

Attempted: paperless

Partial log (click to expand)
```
documents/tests/test_mail.py ...                                         [ 47%]
documents/tests/test_matchables.py ..........                            [ 59%]
documents/tests/test_models.py ..                                        [ 61%]
paperless_tesseract/tests/test_date.py ............................      [ 95%]
paperless_tesseract/tests/test_ocr.py ..                                 [ 97%]
paperless_tesseract/tests/test_signals.py ..                             [100%]

==================== 82 passed, 2 skipped in 76.62 seconds =====================
cannot link '/nix/store/.links/1iaj3s31gnwicm04pmsxkns696qi1dfllkmgnxn1fw74c8a5ns7f' to '/nix/store/7r8lwg4p9yj9y3wklw80h29gmjdlkr3x-paperless-2.6.0-pre/share/paperless/manage.py': No space left on device
/nix/store/7r8lwg4p9yj9y3wklw80h29gmjdlkr3x-paperless-2.6.0-pre
```
