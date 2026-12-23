From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Wed, 23 Dec 2026 14:18:56 +0000
Message-ID: <600487.c7995978494@nixpkgs.nixlore.dev>
In-Reply-To: <600487@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#issuecomment-7995978494
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223141856.R9OXGA5mFM36S0vMyvP-tATQzP_8RRoHZthkLY03_ew@z>

I have implemented the `doRename` solution and also rebased onto master. Everything works for me so far, tests are passing.
@scvalex are you still getting the trace messages?

EDIT: now the custom warnings don't work anymore and just trigger all the time, I will try to use `warn = true;` in the doRename and look if those work the way we want them
