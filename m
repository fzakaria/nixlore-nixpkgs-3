From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: kconfig-5.54.0: 1 advisory
Date: Wed, 02 Oct 2019 21:01:38 +0000
Message-ID: <70102.c537679033@nixpkgs.nixlore.dev>
In-Reply-To: <70102@nixpkgs.nixlore.dev>
References: <70102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70102#issuecomment-537679033
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel can you use `name = "CVE-2019-14744.patch";` or something that contains the CVE id when patching security vulnerabilities? vulnix relies on this to know whether a given CVE has been patched or not. I noticed this was not done in #70263, so it would still be flagged as vulnerable by automation.
