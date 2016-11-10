From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 8
Date: Thu, 10 Nov 2016 01:58:50 +0000
Message-ID: <20274.c259581751@nixpkgs.nixlore.dev>
In-Reply-To: <20274@nixpkgs.nixlore.dev>
References: <20274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20274#issuecomment-259581751
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#705566 libreswan: denial of service

CVE-2016-5361 was misissued because this is a protocol flaw. See http://www.openwall.com/lists/oss-security/2016/06/13/1.
