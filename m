From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.3.1 -> 2.3.2
Date: Sat, 18 May 2019 02:44:53 +0000
Message-ID: <61626.c493642441@nixpkgs.nixlore.dev>
In-Reply-To: <61626@nixpkgs.nixlore.dev>
References: <61626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61626#issuecomment-493642441
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. They seem to have vendored a copy of LAME into the Audacity codebase between 2.3.1 and 2.3.2; it's not obvious whether the external dependency is used when provided, or if the internal one is always used (such that the external one could be dropped).
