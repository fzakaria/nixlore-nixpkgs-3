From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Virtualbox Guest Additions fix
Date: Fri, 15 Jul 2016 00:46:13 +0000
Message-ID: <16964.c232832362@nixpkgs.nixlore.dev>
In-Reply-To: <16964@nixpkgs.nixlore.dev>
References: <16964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16964#issuecomment-232832362
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to just rollback the VirtualBox update to 5.0.12 on release-16.03. We really don't need the newer version in 16.03 AFAICT.
