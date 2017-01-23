From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Mon, 23 Jan 2017 06:59:56 +0000
Message-ID: <21866.c274413883@nixpkgs.nixlore.dev>
In-Reply-To: <21866@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#issuecomment-274413883
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Jan 21, 2017 at 01:26:31PM -0800, Peter J. Jones wrote:

> @avnik If rmilter can't listen on more than one socket the Nix module shouldn't allow someone to configure more than one socket. 
> 

Correct.
Will try to improve it from my side (unless you want to do it as part of
this PR)
