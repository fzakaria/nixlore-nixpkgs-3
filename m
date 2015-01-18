From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proot: allow static compilation
Date: Sun, 18 Jan 2015 21:01:12 +0000
Message-ID: <5142.c70425712@nixpkgs.nixlore.dev>
In-Reply-To: <5142@nixpkgs.nixlore.dev>
References: <5142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5142#issuecomment-70425712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to make talloc static build unconditional? It is a dependency of many things via samba
