From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Wed, 15 Mar 2017 18:18:47 +0000
Message-ID: <23878.c286833764@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-286833764
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you're right, I think it's the `sync`. Why would a `sync` take that long? The machine just started up, and although it did install some new stuff, I wouldn't expect it to be that painfully slow.
