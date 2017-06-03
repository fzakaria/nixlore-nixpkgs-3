From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 1.4.0 -> 1.5.0
Date: Sat, 03 Jun 2017 06:08:43 +0000
Message-ID: <26322.c305954408@nixpkgs.nixlore.dev>
In-Reply-To: <26322@nixpkgs.nixlore.dev>
References: <26322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26322#issuecomment-305954408
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can make a patch to copy both scripts instead and sent it also to upstream. This should be never the correct way to install those scripts. If the scripts are only required for development, they can be removed instead.
