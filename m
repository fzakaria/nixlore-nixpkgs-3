From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-graphical-base.nix: adding git
Date: Wed, 05 Feb 2020 22:50:26 +0000
Message-ID: <79098.c582651123@nixpkgs.nixlore.dev>
In-Reply-To: <79098@nixpkgs.nixlore.dev>
References: <79098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79098#issuecomment-582651123
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst No, there wasn't any particular reason to use `gitFull`. I have changed it to `git`.

The impact on the size of the ISO is ~ 14MiB.
