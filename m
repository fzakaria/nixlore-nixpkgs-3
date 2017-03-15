From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current NetworkManager in `master` causes a build failure by creating/accessing /homeless-shelter
Date: Wed, 15 Mar 2017 17:56:22 +0000
Message-ID: <23928.c286826927@nixpkgs.nixlore.dev>
In-Reply-To: <23928@nixpkgs.nixlore.dev>
References: <23928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23928#issuecomment-286826927
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing someone does `mkdir -p $HOME/...` at some point. Curious how it even had the permissions needed to create a directory in root though...
