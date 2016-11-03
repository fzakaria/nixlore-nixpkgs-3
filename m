From: "cklin" <cklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Thu, 03 Nov 2016 01:33:31 +0000
Message-ID: <20072.c258047430@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-258047430
X-GitHub-Login: cklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for unintentionally violating nixpkgs policy.

I believe that `nix-prefetch-apt` can be written.  But I don't see how that helps with this situation - calling `nix-prefetch-apt` from a derivation would still violate (what I infer to be) nixpkgs policy.
