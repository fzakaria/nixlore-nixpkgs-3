From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin: better plugin support
Date: Mon, 21 Nov 2016 15:37:19 +0000
Message-ID: <8999.c261971979@nixpkgs.nixlore.dev>
In-Reply-To: <8999@nixpkgs.nixlore.dev>
References: <8999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8999#issuecomment-261971979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire: it's just `pidgin` attribute that you can `.override { plugins = [ .... ]; }`. I believe there's no documentation about the way it's plugged-in, and it's really trivial ATM.
