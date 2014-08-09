From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unzip support in the generic builder
Date: Sat, 09 Aug 2014 10:54:11 +0000
Message-ID: <3502.c51683625@nixpkgs.nixlore.dev>
In-Reply-To: <3502@nixpkgs.nixlore.dev>
References: <3502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3502#issuecomment-51683625
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a branch that improves modularisation of stdenv. Among other things, it moves zip support out of stdenv: https://github.com/edolstra/nixpkgs/commit/d7b356f73b41640f5ee741f004c4fb41e0471d30

I don't think that adding `unzip` as a standard dependency of stdenv is necessary, because zip files are actually pretty rare in Nixpkgs (compared to tar).
