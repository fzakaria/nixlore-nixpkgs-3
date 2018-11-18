From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] harfbuzzFull: fix CoreText support
Date: Sun, 18 Nov 2018 17:46:21 +0000
Message-ID: <50608.c439711412@nixpkgs.nixlore.dev>
In-Reply-To: <50608@nixpkgs.nixlore.dev>
References: <50608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50608#issuecomment-439711412
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this might not be the fix – the libharfbuzz-icu dylibs still don't have the coretext symbols…
