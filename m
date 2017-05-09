From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use consistent package naming for HEAD.nix files
Date: Tue, 09 May 2017 14:47:17 +0000
Message-ID: <25631.c300188482@nixpkgs.nixlore.dev>
In-Reply-To: <25631@nixpkgs.nixlore.dev>
References: <25631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25631#issuecomment-300188482
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht the reason to this is because nix won't handle non numbers as a version. So `foo-ars213h` and `foo-1233.33` are different pkgs for it.
