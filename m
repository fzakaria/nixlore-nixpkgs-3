From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: 0.10.0 -> 0.11.4
Date: Wed, 04 Jul 2018 22:29:03 +0000
Message-ID: <43024.c402567211@nixpkgs.nixlore.dev>
In-Reply-To: <43024@nixpkgs.nixlore.dev>
References: <43024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43024#issuecomment-402567211
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix-shell --pure -I nixpkgs=. -p coursera-dl --run "coursera-dl"
Traceback (most recent call last):
  File "/nix/store/hm287cky1fz2ly43w09g1w2dxz32s5kr-coursera-dl-0.11.4/bin/.coursera-dl-wrapped", line 8, in <module>
    from coursera.coursera_dl import main
  File "/nix/store/hm287cky1fz2ly43w09g1w2dxz32s5kr-coursera-dl-0.11.4/lib/python3.6/site-packages/coursera/coursera_dl.py", line 73, in <module>
    from .api import expand_specializations
  File "/nix/store/hm287cky1fz2ly43w09g1w2dxz32s5kr-coursera-dl-0.11.4/lib/python3.6/site-packages/coursera/api.py", line 19, in <module>
    import attr
ModuleNotFoundError: No module named 'attr'
```
Not sure how to contribute to the bot's repo - so I opened #43050 with the fix
