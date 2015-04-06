From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 16:10:23 +0000
Message-ID: <7212.c90126893@nixpkgs.nixlore.dev>
In-Reply-To: <7212@nixpkgs.nixlore.dev>
References: <7212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7212#issuecomment-90126893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thinking even further, we could have NixOS Hardened to pass the SCAP compliance checker (XCCDF+OVAL)
e.g. 
https://securityblog.redhat.com/2013/11/13/automated-auditing-the-system-using-scap-2/
https://fedorahosted.org/scap-security-guide/wiki/usageguide
