From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 1.2.2 -> 2.0.0
Date: Fri, 31 Aug 2018 22:57:42 +0000
Message-ID: <45806.c417809177@nixpkgs.nixlore.dev>
In-Reply-To: <45806@nixpkgs.nixlore.dev>
References: <45806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45806#issuecomment-417809177
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl i think this version should work aith Aarch and mostly-work with Darwin.  I don't know where to find `sandbox-exec` to put it in the path, but everything else `opam` needs should be there, and if it happens to be in the path anyway `opam` will find it.  I haven't been able to try actual builds of OPAM packages on Darwin yet because I only have limited access to suitable machines right now.
