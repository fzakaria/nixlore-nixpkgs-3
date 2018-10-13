From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] COPYING: move notice to README.md
Date: Sat, 13 Oct 2018 15:49:43 +0000
Message-ID: <48320.c429552318@nixpkgs.nixlore.dev>
In-Reply-To: <48320@nixpkgs.nixlore.dev>
References: <48320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48320#issuecomment-429552318
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@armijnhemel This keeps `COPYING` file, just removes notice out of it. The rationale is that it makes GitHub recognize that license and offer user-friendly metadata. For example of how it's going to look like, see: https://github.com/NixOS/ofborg/blob/released/LICENSE

IANAL and all, but this notice seems to be purely informative and doesn't change actual licensing terms (and for legal purposes it wouldn't matter in which file it is anyway).
