From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Tue, 13 Feb 2018 17:49:12 +0000
Message-ID: <33459.c365347246@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#issuecomment-365347246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hamishmack Apparently, https://github.com/NixOS/nixpkgs/pull/34765 got merged, which uses to Apple’s WebKit on Darwin. Maybe we can go with it for now and if fix it later, if the two WebKit libraries clash.
