From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xml2rfc: init at 2.9.6
Date: Sun, 18 Mar 2018 07:16:51 +0000
Message-ID: <37304.c373977751@nixpkgs.nixlore.dev>
In-Reply-To: <37304@nixpkgs.nixlore.dev>
References: <37304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37304#issuecomment-373977751
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrashk xm2rfc appears to be primarily an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
