From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4Full: update from 4.3.6 to 4.3.8
Date: Wed, 13 Apr 2016 16:02:58 +0000
Message-ID: <14661.c209524396@nixpkgs.nixlore.dev>
In-Reply-To: <14661@nixpkgs.nixlore.dev>
References: <14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14661#issuecomment-209524396
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed commit description to:

> Fixes the following security issues:
> - CVE-2015-5370 (Multiple errors in DCE-RPC code)
> - CVE-2016-2110 (Man in the middle attacks possible with NTLMSSP)
> - CVE-2016-2111 (NETLOGON Spoofing Vulnerability)
> - CVE-2016-2112 (LDAP client and server don't enforce integrity)
> - CVE-2016-2113 (Missing TLS certificate validation)
> - CVE-2016-2114 ("server signing = mandatory" not enforced)
> - CVE-2016-2115 (SMB IPC traffic is not integrity protected)
> - CVE-2016-2118 (SAMR and LSA man in the middle attacks possible)
> 
> See http://badlock.org/ for details.

And pushed to release-16.03.
