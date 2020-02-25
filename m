From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Tue, 25 Feb 2020 23:22:32 +0000
Message-ID: <80952.c591131126@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-591131126
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the cipher and TLS defaults should track [Mozilla's TLS configuration generator](https://ssl-config.mozilla.org/); it's the most reliably up-to-date source of configurations over the range of security-compatibility in my opinion. I use the Intermediate ciphers in my nginx configuration and experience no issues with TLS v1.2.
