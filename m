From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tealdeer: init at 1.0.0
Date: Wed, 11 Apr 2018 14:48:26 +0000
Message-ID: <38766.c380479732@nixpkgs.nixlore.dev>
In-Reply-To: <38766@nixpkgs.nixlore.dev>
References: <38766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38766#issuecomment-380479732
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently i have problems on darwin since it looks for CACerts in `/etc/ssh/cert.pem` what don't exist.

Maybe the current version works, but i have to compile many packages. Could take some hours.

This seem still to be a huge issue https://github.com/NixOS/nixpkgs/issues/8247
