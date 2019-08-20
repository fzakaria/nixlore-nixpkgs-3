From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: tie version to rustc's
Date: Tue, 20 Aug 2019 15:08:13 +0000
Message-ID: <66728.c523058828@nixpkgs.nixlore.dev>
In-Reply-To: <66728@nixpkgs.nixlore.dev>
References: <66728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66728#issuecomment-523058828
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm `nix-build -A rustPackages.rls` works on `x86_64-linux`.
