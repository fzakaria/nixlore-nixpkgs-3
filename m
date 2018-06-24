From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: 1.28.3 -> 1.28.4, fix fsck exit code
Date: Sun, 24 Jun 2018 13:25:25 +0000
Message-ID: <41024.c399756332@nixpkgs.nixlore.dev>
In-Reply-To: <41024@nixpkgs.nixlore.dev>
References: <41024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41024#issuecomment-399756332
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I cannot test it super easily: It requires to trigger a fsck that fixes errors (e.g. by shutting down hard at the right time), and I found it on physical hardware (should be reproducible in VMs as well though).

So I'm OK with having this in non-staging only with the next NixOS release.

I have reviewed the upstream patch and it should fix our issue.
