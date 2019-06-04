From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: correct description of numerical input
Date: Tue, 04 Jun 2019 13:24:31 +0000
Message-ID: <62659.c498670069@nixpkgs.nixlore.dev>
In-Reply-To: <62659@nixpkgs.nixlore.dev>
References: <62659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62659#issuecomment-498670069
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A further improvement is to enforce these constraints with types, e.g., `types.int` or whatever is appropriate in this case.
