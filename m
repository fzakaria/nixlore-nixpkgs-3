From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual contains obsolete ACME instructions
Date: Mon, 09 Jan 2017 15:29:08 +0000
Message-ID: <20698.c271313351@nixpkgs.nixlore.dev>
In-Reply-To: <20698@nixpkgs.nixlore.dev>
References: <20698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20698#issuecomment-271313351
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, one request for clarification; the new text states that nginx still needs to be restarted "after the ACME certificates arrive".

Does this refer to just the setup phase, or would it need to occur after every certificate renewal (eg. every 3 months for Let's Encrypt)?
