From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Sat, 21 Mar 2020 18:49:05 +0000
Message-ID: <83021.c602086309@nixpkgs.nixlore.dev>
In-Reply-To: <83021@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#issuecomment-602086309
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I only made it fail selecting board games or music collection type so far... which type did you select?

Edit: I investigated a bit and it seems the error happens because of a missing dependency perl-gtk2 which is not in nix yet... so I'll try to package that as well
