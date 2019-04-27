From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: fix crash with term narrower than completions
Date: Sat, 27 Apr 2019 07:56:07 +0000
Message-ID: <60279.c487265165@nixpkgs.nixlore.dev>
In-Reply-To: <60279@nixpkgs.nixlore.dev>
References: <60279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60279#issuecomment-487265165
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the bug. can't we wait for the next update of editline instead this the patch was merged and conditions to trigger are quite specific (if you open the repl in a wide terminal and narrow it afterwards, the bug is not triggered).
