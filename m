From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls-kdh: fix build
Date: Mon, 28 Oct 2019 18:06:17 +0000
Message-ID: <72138.c547075101@nixpkgs.nixlore.dev>
In-Reply-To: <72138@nixpkgs.nixlore.dev>
References: <72138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72138#issuecomment-547075101
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I'm not sure it's worth maintaining an old `nettle` if upstream is never going to update.

About `lutris` : the Dolphin emulator already depends on `mbedtls` and I don't see why it would need this old gnutls fork. @abbradar and @Chiiruno may provide some insight here
