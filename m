From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic failures in Go 1.8 derivation on Darwin
Date: Fri, 06 Oct 2017 13:35:21 +0000
Message-ID: <27611.c334756601@nixpkgs.nixlore.dev>
In-Reply-To: <27611@nixpkgs.nixlore.dev>
References: <27611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27611#issuecomment-334756601
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this hit me with Go 1.9.1 on the Darwin nixpkgs 17.09 channel yesterday. I got several failed builds and initially thought the package was broken, but a subsequent build on the same Nixpkgs checkout with the same config worked.
