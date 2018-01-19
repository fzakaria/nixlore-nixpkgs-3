From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Fri, 19 Jan 2018 19:18:56 +0000
Message-ID: <28029.c359063014@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-359063014
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-321176884 goes, I'm also in favor of either solution 1 or 3. I'd say that if the breakage in `nixpkgs` with 3 is minimal, that's better. But it's not worth the effort of going through and fixing hundreds of derivations, so if it comes to that, 1 is probably better.
