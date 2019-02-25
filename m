From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 62: openssl-1.1.1a: 1 advisory
Date: Mon, 25 Feb 2019 17:43:26 +0000
Message-ID: <56366.c467106954@nixpkgs.nixlore.dev>
In-Reply-To: <56366@nixpkgs.nixlore.dev>
References: <56366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56366#issuecomment-467106954
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually seems to be Apache httpd:

>  Fixed in Apache httpd 2.4.38
> important: mod_ssl 2.4.37 remote DoS when used with OpenSSL 1.1.1 (CVE-2019-0190)

Source: https://httpd.apache.org/security/vulnerabilities_24.html
