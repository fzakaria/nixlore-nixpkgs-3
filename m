From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmvault: New package
Date: Wed, 05 Jun 2013 23:12:29 +0000
Message-ID: <591.c19015427@nixpkgs.nixlore.dev>
In-Reply-To: <591@nixpkgs.nixlore.dev>
References: <591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591#issuecomment-19015427
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I don't understand python packaging or these packages, but why the IMAPClient tries to do some downloads within the builder? That's sure to fail, by design it isn't allowed.
