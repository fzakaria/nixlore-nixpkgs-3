From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: nginx is required to serve challenge, but does not start without certs
Date: Sun, 22 May 2016 22:18:14 +0000
Message-ID: <12655.c220860002@nixpkgs.nixlore.dev>
In-Reply-To: <12655@nixpkgs.nixlore.dev>
References: <12655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12655#issuecomment-220860002
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#15562 has changed quite a bit, but it is now usable for any webserver. It adds the option `security.acme.preliminarySelfsigned`, which will automatically generate self-signed certificates for any of the ACME certs that isn't created yet. The documentation includes an example for Nginx.

It isn't merged yet, so more eyes are very welcome.
