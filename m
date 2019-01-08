From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: remove sys_select patch
Date: Tue, 08 Jan 2019 15:17:31 +0000
Message-ID: <53622.c452334835@nixpkgs.nixlore.dev>
In-Reply-To: <53622@nixpkgs.nixlore.dev>
References: <53622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53622#issuecomment-452334835
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is indeed no longer necessary, as far as I can tell, hence it’s removal from Gentoo. You beat me to a PR, but I’ve been using an unpatched version for a few days now. 

Could you please remove the patch and change the base of this PR to staging?
