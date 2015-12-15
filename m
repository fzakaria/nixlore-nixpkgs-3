From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Tue, 15 Dec 2015 11:11:49 +0000
Message-ID: <10101.c164731251@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-164731251
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The feature sounds like a good idea in theory, and other distros like Ubuntu also enable it by default. Being able to disable it for specific interfaces would solve most issues, the only thing it doesn't cover is dynamically created interface.
