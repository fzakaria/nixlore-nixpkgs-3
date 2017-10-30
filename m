From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 28
Date: Mon, 30 Oct 2017 12:09:42 +0000
Message-ID: <30959.c340425681@nixpkgs.nixlore.dev>
In-Reply-To: <30959@nixpkgs.nixlore.dev>
References: <30959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30959#issuecomment-340425681
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openldap [CVE-2017-14159](https://security-tracker.debian.org/tracker/CVE-2017-14159) is a minor issue with PID file creation. It is only really applicable if initscripts are used, so NixOS isn't even vulnerable since our openldap service neither uses nor creates a PID file. Ticked off.
