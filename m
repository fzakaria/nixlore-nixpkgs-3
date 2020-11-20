From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: document the canonical files in `/nix-support`
Date: Fri, 20 Nov 2020 17:52:10 +0000
Message-ID: <46141.c731316045@nixpkgs.nixlore.dev>
In-Reply-To: <46141@nixpkgs.nixlore.dev>
References: <46141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46141#issuecomment-731316045
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> legitimate question: why arent those in nix's DB?

They are mostly defined in the `nixpkgs` (stdenv) implementation, not in nix itself. Maybe I’m understanding the question wrong
