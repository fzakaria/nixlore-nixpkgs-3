From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Just strip everything by default, fully tested version :-)
Date: Fri, 20 May 2016 14:25:23 +0000
Message-ID: <15339.c220620133@nixpkgs.nixlore.dev>
In-Reply-To: <15339@nixpkgs.nixlore.dev>
References: <15339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15339#issuecomment-220620133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way of adding null byte seems not to work, judging from `while read -r -d $'\0' f; do echo "$f"; done <<< "foo"$'\0'`.
