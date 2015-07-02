From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Thu, 02 Jul 2015 06:29:09 +0000
Message-ID: <8560.c117923465@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-117923465
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the reason to switch to `stdenv_32bit` for Chromium? Also, I think we really want to just exclude stripping NaCl binaries, not all binaries.
