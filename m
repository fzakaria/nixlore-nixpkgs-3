From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Mon, 04 Jun 2018 22:20:13 +0000
Message-ID: <41452.c394518937@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-394518937
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation!
I've bisected curl to find that the first bad commit is https://github.com/curl/curl/commit/67636222f42b7db146b963deb577a981b4fcdfa2, but I don't understand the issue yet.
I'd like to merge this PR now, and probably downgrade curl in `staging` later.
