From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] misc cross fixes, batch 4
Date: Sun, 28 Jan 2018 19:34:17 +0000
Message-ID: <34198.c361089119@nixpkgs.nixlore.dev>
In-Reply-To: <34198@nixpkgs.nixlore.dev>
References: <34198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34198#issuecomment-361089119
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dep used to work OK on Darwin (apparently), up to this PR which added a configure flag for Darwin (`--with-libiconv=gnu`).
