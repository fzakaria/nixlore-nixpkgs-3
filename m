From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Sun, 18 Nov 2018 09:54:12 +0000
Message-ID: <49417.c439680468@nixpkgs.nixlore.dev>
In-Reply-To: <49417@nixpkgs.nixlore.dev>
References: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417#issuecomment-439680468
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a derivation sets `disallowedReferences`, then it is clear what is not allowed. If `mkDerivation` sets it, then it can be quite surprising to get the message: `output ... is not allowed to refer to the following paths:`. What can we do to improve this?
