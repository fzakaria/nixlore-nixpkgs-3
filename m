From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Sat, 30 Nov 2019 08:59:41 +0000
Message-ID: <74656.c559930440@nixpkgs.nixlore.dev>
In-Reply-To: <74656@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#issuecomment-559930440
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 : I believe the fork is not required since it is available only for some edge-case hardware. Furthermore, this fork seems to require that the fingerprint reader has been initialized with a Windows setup. The main issue is that some people may already be using it, and it will simply drop the support for them : which is not what they would expect. On other distros this would have been put in a user repositories (like ArchLinux's AUR).

I do not know what are the guidelines for a package to be added or removed to/from NixOS repositories. Is there any documentation I can refer to ?
