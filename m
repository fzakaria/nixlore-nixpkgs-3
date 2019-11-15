From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: build with gl2ps
Date: Fri, 15 Nov 2019 11:36:12 +0000
Message-ID: <70772.c554327103@nixpkgs.nixlore.dev>
In-Reply-To: <70772@nixpkgs.nixlore.dev>
References: <70772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70772#issuecomment-554327103
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jotting down for later: darwin fails because qt4 is no longer supported on that platform; I don't get why aarch64 fails with `Package ‘octave-5.1.0’ in [...] is not supported on ‘aarch64-linux’, refusing to evaluate.`, because `platforms = linux ++ darwin`.
