From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl is broken on staging
Date: Sun, 10 Jan 2016 04:33:35 +0000
Message-ID: <12279.c170313813@nixpkgs.nixlore.dev>
In-Reply-To: <12279@nixpkgs.nixlore.dev>
References: <12279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12279#issuecomment-170313813
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the entire change to `cyrus-sasl` in https://github.com/NixOS/nixpkgs/commit/a472d836f674fe388018aaee75983e3400a77db4#diff-5a7815c6959a4fffdad035eebcddf9bbR1 fixes it. @ysangkok can I revert that? I'm willing to take a hit on FreeBSD if it breaks Linux and Darwin :smile: or do you have a quick fix that will make it better?
