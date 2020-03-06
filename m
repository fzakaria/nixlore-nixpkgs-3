From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: place cross-compiled target libraries in lib output
Date: Fri, 06 Mar 2020 03:52:46 +0000
Message-ID: <81844.c595587453@nixpkgs.nixlore.dev>
In-Reply-To: <81844@nixpkgs.nixlore.dev>
References: <81844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81844#issuecomment-595587453
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Isn't your eventual goal to always cross-compile and use prefixed compilers (#44583 #21471), in which case this would be the correct solution and `$targetConfig` would be set even for native builds.
