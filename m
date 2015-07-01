From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt54: fix setup-hook.sh, lib/ was not populated in some cases
Date: Wed, 01 Jul 2015 18:54:56 +0000
Message-ID: <8590.c117794894@nixpkgs.nixlore.dev>
In-Reply-To: <8590@nixpkgs.nixlore.dev>
References: <8590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8590#issuecomment-117794894
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be OK. I am about to merge another change to the Qt setup hook; I will merge this immediately after so we don't stack rebuilds. (Although Hydra is so far behind, it may not matter.)
