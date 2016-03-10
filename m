From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive pygmentex package has a Python 2 script that does not work
Date: Thu, 10 Mar 2016 15:46:18 +0000
Message-ID: <10885.c194914896@nixpkgs.nixlore.dev>
In-Reply-To: <10885@nixpkgs.nixlore.dev>
References: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885#issuecomment-194914896
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing new here?

A similar problem happens with `pythontex`:
```
$ pythontex
Traceback (most recent call last):
  File "/nix/store/clvqqknjxa0ynwn9ps2b6kc1kin75qyw-texlive-pythontex-0.13/scripts/pythontex/pythontex.py", line 50, in <module>
    import pythontex2 as pythontex
  File "/nix/store/clvqqknjxa0ynwn9ps2b6kc1kin75qyw-texlive-pythontex-0.13/scripts/pythontex/pythontex2.py", line 61, in <module>
    from pygments.styles import get_all_styles
ImportError: No module named pygments.styles
```
