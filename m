From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune: Prefix version with 'v'
Date: Sun, 18 Nov 2018 19:09:53 +0000
Message-ID: <50617.r176101652@nixpkgs.nixlore.dev>
In-Reply-To: <50617@nixpkgs.nixlore.dev>
References: <50617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50617#pullrequestreview-176101652
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No that's wrong. In nixpkgs a version **must** start with a number
https://nixos.org/nixpkgs/manual/#sec-package-naming

>  The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3.1rc2".
