From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl doesnt cross compile
Date: Sun, 18 Nov 2018 06:49:48 +0000
Message-ID: <50539.c439671890@nixpkgs.nixlore.dev>
In-Reply-To: <50539@nixpkgs.nixlore.dev>
References: <50539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50539#issuecomment-439671890
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was looking into this and noticed they made a new release (finally!), maybe it fixes your issue: #50546 .

And yes the autoconf/libtool bits in the last release (2.1.26) were very broken, this should be fixed now!
