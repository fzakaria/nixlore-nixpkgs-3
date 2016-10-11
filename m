From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS lacks linux modules.builtin file
Date: Tue, 11 Oct 2016 09:46:41 +0000
Message-ID: <19426.c252863224@nixpkgs.nixlore.dev>
In-Reply-To: <19426@nixpkgs.nixlore.dev>
References: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426#issuecomment-252863224
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the cause for the discrepancy is that modules.builtin got deleted if you have any additional module packages, which I don't have in my config.
