From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: allow compilers to specify unsupported hardening modes
Date: Tue, 02 Jan 2018 16:26:37 +0000
Message-ID: <29483.c354806470@nixpkgs.nixlore.dev>
In-Reply-To: <29483@nixpkgs.nixlore.dev>
References: <29483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29483#issuecomment-354806470
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnikolic Well, I wouldn't want it to be *too* seemless less we accidentally end up with less clean machine code. Making the opt-out static and determinable from Nix, not just bash/builders themselves, seems to me like a sweet spot.

Do you agree that no SPP seems to be a stage-static thing in generally, or mingw stage static thing in particular?
