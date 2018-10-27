From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Sat, 27 Oct 2018 15:10:18 +0000
Message-ID: <49170.c433628802@nixpkgs.nixlore.dev>
In-Reply-To: <49170@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#issuecomment-433628802
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Is there a reason for adding `doCheck = false`? Per [manual entry](https://nixos.org/nixpkgs/manual/#ssec-check-phase) it seems to be by default false anyway?

Anyway, included it anyway to make it explicit.
