From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Sun, 26 Jul 2015 18:00:00 +0000
Message-ID: <8938.c125023273@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-125023273
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about a `networking.portknocking.strict` option which will throw an `abort` if there are other open ports?
