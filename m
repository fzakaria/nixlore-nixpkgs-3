From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix CVE-2016-2177
Date: Tue, 23 Aug 2016 13:14:38 +0000
Message-ID: <17928.c241725982@nixpkgs.nixlore.dev>
In-Reply-To: <17928@nixpkgs.nixlore.dev>
References: <17928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17928#issuecomment-241725982
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has a very low priority upstream. Even Debian and Red Hat (who don't have the rebuild all dependent packages) didn't update their openssl packages for this issue.

See https://bugzilla.redhat.com/show_bug.cgi?id=1341705 & https://security-tracker.debian.org/tracker/CVE-2016-2177.

So :-1: from me.
