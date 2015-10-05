From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: adopt mozilla's SSL configuration recommendation
Date: Mon, 05 Oct 2015 16:23:17 +0000
Message-ID: <10231.c145590093@nixpkgs.nixlore.dev>
In-Reply-To: <10231@nixpkgs.nixlore.dev>
References: <10231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10231#issuecomment-145590093
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I agree that it's best to let OpenSSL/LibreSSL to manage the cipher suite.

A bit OT but https://www.nixos.org/ doesn't return a valid SSL certificate. Otherwise than that SSLLabs seems pretty happy: https://www.ssllabs.com/ssltest/analyze.html?d=nixos.org
