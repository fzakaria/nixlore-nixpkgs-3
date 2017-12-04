From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Enable parallel building for CMake based projects by default
Date: Mon, 04 Dec 2017 16:50:56 +0000
Message-ID: <32271.c349024345@nixpkgs.nixlore.dev>
In-Reply-To: <32271@nixpkgs.nixlore.dev>
References: <32271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-349024345
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I had noticed that large rebuilds were sometimes pushing load to a multiple of `--cores` on my machine, but I never really found the culprit.  Hopefully this are most of the cases.
