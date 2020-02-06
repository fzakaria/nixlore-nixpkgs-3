From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnash: fix build with pangox-compat
Date: Thu, 06 Feb 2020 21:38:38 +0000
Message-ID: <79385.c583123645@nixpkgs.nixlore.dev>
In-Reply-To: <79385@nixpkgs.nixlore.dev>
References: <79385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79385#issuecomment-583123645
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably mark pango with `meta.knownVulnerabilities = [ "unmainatained" ];`.
