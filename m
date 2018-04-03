From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: No more darwin conditionals
Date: Tue, 03 Apr 2018 17:37:50 +0000
Message-ID: <38399.c378334317@nixpkgs.nixlore.dev>
In-Reply-To: <38399@nixpkgs.nixlore.dev>
References: <38399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38399#issuecomment-378334317
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy urgg... my guess is the lack of a `binutils-unwrapped` preservation override in the Darwin bootstrapping before this caused the mass rebuild. Rebased.
