From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: add enableGitAnnex option
Date: Sat, 23 Sep 2017 10:36:29 +0000
Message-ID: <29692.c331625599@nixpkgs.nixlore.dev>
In-Reply-To: <29692@nixpkgs.nixlore.dev>
References: <29692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29692#issuecomment-331625599
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another question. Is it ok to **silently** (without adding a comment) use the additive property of an option, like I did here with `services.gitolite.extraGitoliteRc`?
