From: "Gomez" <Gomez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Tue, 29 Mar 2016 12:21:42 +0000
Message-ID: <10101.c202865213@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-202865213
X-GitHub-Login: Gomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the workaround is invalid. I need to turn firewall of to get dhcp working for my kvm guests.
