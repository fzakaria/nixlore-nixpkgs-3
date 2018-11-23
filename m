From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-web: init at 0.3.5
Date: Fri, 23 Nov 2018 14:51:08 +0000
Message-ID: <50955.c441259770@nixpkgs.nixlore.dev>
In-Reply-To: <50955@nixpkgs.nixlore.dev>
References: <50955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50955#issuecomment-441259770
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
