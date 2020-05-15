From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimshot: init at 2020-05-08
Date: Fri, 15 May 2020 10:25:29 +0000
Message-ID: <87831.r412520398@nixpkgs.nixlore.dev>
In-Reply-To: <87831@nixpkgs.nixlore.dev>
References: <87831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87831#pullrequestreview-412520398
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I once looked into this but seem to have forgotten about it or dropped it for some reason. My plan was to add a package `sway-contrib` with all scripts from the `contrib` directory. I just pushed the latest version I could find here: https://github.com/primeos/nixpkgs/commit/2b079e57ddd470db7ea28debb8066035eb5ab10c
Could you have a look at this and maybe finish it (IIRC I never tested it and some dependencies are most likely still missing)? Feel free to use `--reset-author` on my existing commit ;)

**Edit:** Ideally all scripts should work with `nix-shell --pure` (forgot to mention that :o).
