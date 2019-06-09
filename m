From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not apply patches
Date: Sun, 09 Jun 2019 09:56:42 +0000
Message-ID: <36952.c500200027@nixpkgs.nixlore.dev>
In-Reply-To: <36952@nixpkgs.nixlore.dev>
References: <36952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36952#issuecomment-500200027
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed, `cargoPatches` is the way to go.
