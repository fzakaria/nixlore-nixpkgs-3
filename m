From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos default channel: use http instead of https
Date: Mon, 21 Jul 2014 09:08:06 +0000
Message-ID: <2688.c49584651@nixpkgs.nixlore.dev>
In-Reply-To: <2688@nixpkgs.nixlore.dev>
References: <2688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2688#issuecomment-49584651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, it was claimed that https isn't possible on the Amazon cloud hosting (at least not with our certificates). I don't have a clue what's the consensus about these things, considering reactions to this issue and contents of the manual.

Manual suggests using http, then shows an example with https, and `system.defaultChannel` has https default... CC @edolstra
