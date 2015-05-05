From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Tue, 05 May 2015 03:58:50 +0000
Message-ID: <7681.c98939166@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98939166
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now supports patching the libc and gcc headers with a few exceptions needed so that gcc and glibc do not depend on bootstrap-tools. Everything looks solid except for the derivations like bootstrap-tools which take include paths outside the store.
