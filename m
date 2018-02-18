From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matrix-synapse requires pynacl==0.3.0
Date: Sun, 18 Feb 2018 11:26:03 +0000
Message-ID: <34959.c366509198@nixpkgs.nixlore.dev>
In-Reply-To: <34959@nixpkgs.nixlore.dev>
References: <34959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34959#issuecomment-366509198
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best solution might be to backport https://github.com/matrix-org/synapse/pull/2888 if it gets accepted.
