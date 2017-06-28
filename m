From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: installer.nix test: test ZFS install use case
Date: Wed, 28 Jun 2017 21:51:51 +0000
Message-ID: <26917.c311802735@nixpkgs.nixlore.dev>
In-Reply-To: <26917@nixpkgs.nixlore.dev>
References: <26917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26917#issuecomment-311802735
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Github is most definitely broken here, since I cannot add single line comments anymore, making reviews impractical. The printf comment refers to not using `echo -n`, but instead using printf %s, because MacOSX doesn't do 'echo -n'.
