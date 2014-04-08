From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Tue, 08 Apr 2014 07:56:42 +0000
Message-ID: <2097.c39820952@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39820952
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I think we should revert to the 13.10 behaviour (use `root` instead of `postgres`). I mean, what was really the problem with that, other than being slightly non-standard?
