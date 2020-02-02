From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] gitea: 1.9.6 -> 1.10.1
Date: Sun, 02 Feb 2020 20:04:42 +0000
Message-ID: <73741.c581171577@nixpkgs.nixlore.dev>
In-Reply-To: <73741@nixpkgs.nixlore.dev>
References: <73741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73741#issuecomment-581171577
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uff, this should be made sure to work in any case -  you can't really control when people do upgrade gitea, and whether they do incremental upgrades or just bump to the latest version, especially if they use the package(s) provided by their distro.
