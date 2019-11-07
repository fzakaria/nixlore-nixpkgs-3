From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: snapshot-157 -> snapshot-161
Date: Thu, 07 Nov 2019 18:11:57 +0000
Message-ID: <71380.c551198610@nixpkgs.nixlore.dev>
In-Reply-To: <71380@nixpkgs.nixlore.dev>
References: <71380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71380#issuecomment-551198610
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b the macvim package requires Xcode to be installed and won't build with the full sandboxed, only the relaxed one. Some day I hope to get it building without Xcode, but for the time being it won't build on ofBorg/Hydra.
