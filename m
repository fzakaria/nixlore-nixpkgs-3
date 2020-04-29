From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[20.03]_dnsmasq:_2.80_=E2=86=92_2.81?=
Date: Wed, 29 Apr 2020 02:41:25 +0000
Message-ID: <86279.c620960853@nixpkgs.nixlore.dev>
In-Reply-To: <86279@nixpkgs.nixlore.dev>
References: <86279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86279#issuecomment-620960853
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Decided for the version bump since it contains lots of other fixes. If we only want to patch the CVE we can add http://thekelleys.org.uk/gitweb/?p=dnsmasq.git;a=commit;h=69bc94779c2f035a9fffdb5327a54c3aeca73ed5.
