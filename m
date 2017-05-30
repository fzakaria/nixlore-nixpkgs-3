From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing compiler paths
Date: Tue, 30 May 2017 17:34:59 +0000
Message-ID: <25637.c304952126@nixpkgs.nixlore.dev>
In-Reply-To: <25637@nixpkgs.nixlore.dev>
References: <25637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25637#issuecomment-304952126
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@traustitj while there's ways you can use virtualenv with nix, it is quite brittle. I advise you to avoid using virtualenv when you can and use `nix-shell` for it instead.
