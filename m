From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sun, 10 May 2026 18:38:45 +0000
Message-ID: <513364.c4416041213@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#issuecomment-4416041213
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260510183845.pVlIAwEWOjWzPTPGCDUsm6hikDZ3gDT3DCDhNu5hOxw@z>

Re-based onto current master.

Also added a patch to make detection of modern `PREEMPT_RT` kernels (6.12 and newer) work. Said addition is verified using a 6.18 kernel with PREEMPT_RT enabled --- it works.
