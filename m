From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Thu, 16 Apr 2020 08:30:27 +0000
Message-ID: <50286.c614497964@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-614497964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not aware of any but it is still good idea to unvendor it. We do not have as strong anti-vendoring policies as Fedora or Debian but using dependencies from Nix is still good here, if just for making the builds more parallelizable.
