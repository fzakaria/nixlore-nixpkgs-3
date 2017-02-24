From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: 3.2.4 -> 3.3.2
Date: Fri, 24 Feb 2017 04:24:21 +0000
Message-ID: <22817.c282200759@nixpkgs.nixlore.dev>
In-Reply-To: <22817@nixpkgs.nixlore.dev>
References: <22817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22817#issuecomment-282200759
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks guys for the feedback. I've removed the --with-system flags and fixed the errors found by test-evaluation.nix, including a naming clash between the R package "import" and the import keyword in nix (fixed in the generation script).
