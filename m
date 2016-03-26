From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transmission: add support for ports < 1024 (needs systemd >= 229)
Date: Sat, 26 Mar 2016 18:33:49 +0000
Message-ID: <14227.c201909766@nixpkgs.nixlore.dev>
In-Reply-To: <14227@nixpkgs.nixlore.dev>
References: <14227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14227#issuecomment-201909766
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation is okay, but I will reiterate what I've said earlier: an nginx reverse proxy is the superior solution.

The RPC/HTTP features of transmission are most likely the least tested wrt. malicious users and I would never expose those parts to the open internet, nor do I think we should make it more convenient to do so.
