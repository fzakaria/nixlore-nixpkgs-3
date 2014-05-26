From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: propable fix for x86_64-darwin build error
Date: Mon, 26 May 2014 20:17:48 +0000
Message-ID: <2761.c44215634@nixpkgs.nixlore.dev>
In-Reply-To: <2761@nixpkgs.nixlore.dev>
References: <2761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2761#issuecomment-44215634
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libintlOrEmpty` is a list, so to get a flat list you can't just add it inside, but you need to append it.
