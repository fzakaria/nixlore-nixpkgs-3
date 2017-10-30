From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 28
Date: Mon, 30 Oct 2017 13:11:50 +0000
Message-ID: <30959.c340439114@nixpkgs.nixlore.dev>
In-Reply-To: <30959@nixpkgs.nixlore.dev>
References: <30959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-340439114
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtiff - we have patches for:

- CVE-2017-9936
- CVE-2017-10688
- CVE-2017-11335
- CVE-2017-12944
- CVE-2017-13726
- CVE-2017-13727

CVE-2017-9937 - appears to be a incorrectly assigned, the bug is in jbigkit package - http://bugzilla.maptools.org/show_bug.cgi?id=2707
