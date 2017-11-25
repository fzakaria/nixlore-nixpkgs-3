From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2: 1.24.0 -> 1.28.0 + split lib and apps
Date: Sat, 25 Nov 2017 22:32:54 +0000
Message-ID: <32040.c346970619@nixpkgs.nixlore.dev>
In-Reply-To: <32040@nixpkgs.nixlore.dev>
References: <32040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32040#issuecomment-346970619
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My only comment (I prematurely hit `Approve`, I meant to leave a comment) is that it would be nice to reference a single input derivation for the source to keep the lib only and the apps derivations in lockstep.
