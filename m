From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Wed, 25 May 2016 21:19:55 +0000
Message-ID: <15596.c221711004@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-221711004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `2>/dev/null` silences the warnings. We might add it, as I don't see what (other) useful error could `set PATH` produce.
