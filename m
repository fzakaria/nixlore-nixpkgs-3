From: "joeyh" <joeyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 18:44:05 +0000
Message-ID: <1725.c34665973@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34665973
X-GitHub-Login: joeyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-annex uses git by running it from PATH.

I installed nixos today, and after nix-env -i git-annex, git was not
installed. This means that for example "git-annex test" fails.

## 

see shy jo
