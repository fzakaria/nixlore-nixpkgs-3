From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Sat, 27 Apr 2019 08:23:21 +0000
Message-ID: <59919.c487266773@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#issuecomment-487266773
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In current nixpkgs, lua5.1 has an extra `hydraPlatforms = stdenv.lib.platforms.linux;` compared to this PR. Should I keep it ? what is that and why only 5.1 has it; not 5.2 or 5.3 ?
