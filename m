From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 56: systemd-239: 3 advisories
Date: Thu, 10 Jan 2019 18:20:43 +0000
Message-ID: <52250.c453199867@nixpkgs.nixlore.dev>
In-Reply-To: <52250@nixpkgs.nixlore.dev>
References: <52250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52250#issuecomment-453199867
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the current patch bundle lacks a patch for CVE-2018-15686, going by the Debian changelog for stretch-backports (which we seem to be using) patch for that CVE was added in version 239-12 whilst we are currently using 239-11. Though there is a new upstream release of systemd available so perhaps that's moot anyway..
