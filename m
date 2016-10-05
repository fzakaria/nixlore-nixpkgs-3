From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.0 -> 2.10.1
Date: Wed, 05 Oct 2016 16:15:15 +0000
Message-ID: <19248.c251722691@nixpkgs.nixlore.dev>
In-Reply-To: <19248@nixpkgs.nixlore.dev>
References: <19248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19248#issuecomment-251722691
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ a mass rebuild, unfortunately. The dependency chain starts like this: git -> fontforge -> dejavu_fonts -> fontconfig. (The last step here was introduced by me, relatively recently 4f73633f26e.)
