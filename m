From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Mon, 05 Dec 2022 15:11:32 +0000
Message-ID: <61974.c1337547482@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-1337547482
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Yeah SBOMs would be the right way to go forward with this, I don't know if they were a thing in 2019 when I initially created the issue :D but it certainly is what I wanted to have. SBOM+VEX is probably the thing we need for nix packages, it can be also an artifact that is part of the store path output ?
