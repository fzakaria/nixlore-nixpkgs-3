From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Mon, 04 Dec 2017 23:00:08 +0000
Message-ID: <32323.c349135672@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-349135672
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I have just pushed another commit that enables `gnome-keyring` by default, like in 5c06711c80d560ee2c090f1373c9757398a52163, which fixes the messages *Reading from keychain failed with error: 'No keychain service available'* when starting the client.
