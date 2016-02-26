From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Fri, 26 Feb 2016 15:38:53 +0000
Message-ID: <8560.c189326192@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-189326192
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the produced binary is 64bit on x86_64. It's some of the downloaded toolchains that are 32bit, and require the 32bit linker.
