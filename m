From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix use with extensions
Date: Mon, 29 Aug 2016 21:42:01 +0000
Message-ID: <17838.c243266124@nixpkgs.nixlore.dev>
In-Reply-To: <17838@nixpkgs.nixlore.dev>
References: <17838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17838#issuecomment-243266124
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved, rebased against master and repushed.

It appears that the other approach to fix #15512 and #16032 would be remove the multi-output of postgresql. This would avoid the env variable used to indicate postgresql where to find libs.
