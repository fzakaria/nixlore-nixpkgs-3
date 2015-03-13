From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse: update to 4.4.2
Date: Fri, 13 Mar 2015 13:57:09 +0000
Message-ID: <6648.c78982492@nixpkgs.nixlore.dev>
In-Reply-To: <6648@nixpkgs.nixlore.dev>
References: <6648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6648#issuecomment-78982492
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel  `nix-hash --type sha256 foo` is really `nix-store --dump foo | sha256sum`
