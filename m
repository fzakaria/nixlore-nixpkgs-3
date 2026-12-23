From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Wed, 23 Dec 2026 23:03:32 +0000
Message-ID: <605285.c8012275571@nixpkgs.nixlore.dev>
In-Reply-To: <605285@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#issuecomment-8012275571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is entirely pointless.

> smtpd_tls_security_level (default: empty)
>
>    The SMTP TLS security level for the Postfix SMTP server; when a non-empty value is specified, this overrides the obsolete parameters [smtpd_use_tls](https://www.postfix.org/postconf.5.html#smtpd_use_tls) and [smtpd_enforce_tls](https://www.postfix.org/postconf.5.html#smtpd_enforce_tls). **This parameter is ignored with "[smtpd_tls_wrappermode](https://www.postfix.org/postconf.5.html#smtpd_tls_wrappermode) = yes".**

https://www.postfix.org/postconf.5.html#smtpd_tls_security_level:~:text=later%2E-,smtpd%5Ftls%5Fsecurity%5Flevel
