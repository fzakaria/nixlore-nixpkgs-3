From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 47 (release-18.09)
Date: Thu, 01 Nov 2018 21:11:36 +0000
Message-ID: <47122.c435188817@nixpkgs.nixlore.dev>
In-Reply-To: <47122@nixpkgs.nixlore.dev>
References: <47122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47122#issuecomment-435188817
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not affected by CVE-2014-2285 for net_snmp because we have the fixed version (fixed in >= 5.7.3_pre3 and we have 5.7.3) and our version of perl is new enough to be unaffected anyway (same for RHEL as in https://bugzilla.redhat.com/show_bug.cgi?id=1072778).
