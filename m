From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix exiv2.pc file
Date: Sun, 01 Mar 2020 13:14:22 +0000
Message-ID: <81091.c593095785@nixpkgs.nixlore.dev>
In-Reply-To: <81091@nixpkgs.nixlore.dev>
References: <81091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81091#issuecomment-593095785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we also report this upstream? Projects should handle both absolute and relative paths in `GNUInstallDirs` flags. It will be ugly without https://gitlab.kitware.com/cmake/cmake/issues/19568
