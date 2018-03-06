From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 20:57:07 +0000
Message-ID: <28029.c370925399@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-370925399
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan great job with the disabled map! It's just the change I wanted.

Yes `bintools-wrapper` will need the same sort of change. I'm fine with two separate env vars or just `NIX_HARDENING_ENABLE`. See https://github.com/NixOS/nixpkgs/pull/28029#discussion_r164167528 for details re the infix salt suff.
