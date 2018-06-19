From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtile: locale.Error: unsupported locale setting
Date: Tue, 19 Jun 2018 07:55:22 +0000
Message-ID: <41784.c398309095@nixpkgs.nixlore.dev>
In-Reply-To: <41784@nixpkgs.nixlore.dev>
References: <41784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41784#issuecomment-398309095
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a very similar error when using khard 0.12.2.
```
$ khard
Traceback (most recent call last):
  File "/nix/store/x1nrik6n21zsggqdlb7xxpx17bnlky5y-khard-0.12.2/bin/.khard-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/x1nrik6n21zsggqdlb7xxpx17bnlky5y-khard-0.12.2/lib/python3.6/site-packages/khard/khard.py", line 1478, in main
    args = parse_args()
  File "/nix/store/x1nrik6n21zsggqdlb7xxpx17bnlky5y-khard-0.12.2/lib/python3.6/site-packages/khard/khard.py", line 1454, in parse_args
    config = Config(args.config)
  File "/nix/store/x1nrik6n21zsggqdlb7xxpx17bnlky5y-khard-0.12.2/lib/python3.6/site-packages/khard/config.py", line 48, in __init__
    locale.setlocale(locale.LC_ALL, '')
  File "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/lib/python3.6/locale.py", line 598, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
```
Any help would be much appreciated!
