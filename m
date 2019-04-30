From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Tue, 30 Apr 2019 18:12:58 +0000
Message-ID: <60456.c488057293@nixpkgs.nixlore.dev>
In-Reply-To: <60456@nixpkgs.nixlore.dev>
References: <60456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60456#issuecomment-488057293
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get:
```
[nix-shell:~/.cache/nix-review/pr-60456]$ arandr 
Traceback (most recent call last):
  File "/nix/store/q68g728ggdmc9c3ig5aax2h6czy9yd5m-arandr-0.1.10/bin/.arandr-wrapped", line 42, in <module>
    from screenlayout.gui import main
  File "/nix/store/q68g728ggdmc9c3ig5aax2h6czy9yd5m-arandr-0.1.10/lib/python2.7/site-packages/screenlayout/gui.py", line 27, in <module>
    import gi
ImportError: No module named gi
```
after testing it with `nix-review pr 50456`
