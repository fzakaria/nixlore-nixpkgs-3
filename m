From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] qutebrowser: make youtube work again
Date: Sun, 10 Jan 2016 13:47:05 +0000
Message-ID: <12295.c170346419@nixpkgs.nixlore.dev>
In-Reply-To: <12295@nixpkgs.nixlore.dev>
References: <12295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12295#issuecomment-170346419
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this happens because of the nss upgrade from 3.20.1 to 3.21 in 86bf3662df02407a940f0a2c1373faf29a424882.  If I switch back to the old `/etc/ssl/certs/ca-certificates.crt` everything works.
