From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Optimization compiler aocc
Date: Sat, 19 Nov 2022 16:48:46 +0000
Message-ID: <80626.c1320922693@nixpkgs.nixlore.dev>
In-Reply-To: <80626@nixpkgs.nixlore.dev>
References: <80626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80626#issuecomment-1320922693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs avoids hardware-specific optimizations, so this could be maintained as an overlay out-of-tree that would upgrade `stdenv` to use `aocc`. Just a suggestion.
