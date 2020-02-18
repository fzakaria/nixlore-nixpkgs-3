From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just adding a vimplugin.
Date: Tue, 18 Feb 2020 03:59:58 +0000
Message-ID: <80368.c587267149@nixpkgs.nixlore.dev>
In-Reply-To: <80368@nixpkgs.nixlore.dev>
References: <80368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80368#issuecomment-587267149
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the "easiest" way would be be to pop off the commits and fix the message

```
git reset HEAD~2
git add pkgs/
git commit -m "vimPlugins.notational-fzf-vim: init at 2019-12-03"
git push .. .. --force
```
