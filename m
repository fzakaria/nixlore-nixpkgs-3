From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp: No batteries detected.
Date: Mon, 09 Nov 2015 14:39:52 +0000
Message-ID: <10923.c155081091@nixpkgs.nixlore.dev>
In-Reply-To: <10923@nixpkgs.nixlore.dev>
References: <10923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10923#issuecomment-155081091
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, do you have a ThinkPad? `tlp` supports advanced operations on a ThinkPad's battery, maybe it's breaking something.

Also please share your `dmesg` on good and bad boots.

Meanwhile, have you noticed any patterns which trigger the bug (aside from a reboot and some random factor)?
