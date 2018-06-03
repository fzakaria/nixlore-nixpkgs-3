From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Sun, 03 Jun 2018 07:20:41 +0000
Message-ID: <41147.c394142717@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-394142717
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shall I make removal of fetchurlBoot part of this PR, or would it be better to create a separate PR afterwards?

Edit: just remembered, the fetchurlBoot does work with mirrors as it will just take the first entry and use that one. So we cannot replace fetchurlBoot with the implementation in this PR yet.
