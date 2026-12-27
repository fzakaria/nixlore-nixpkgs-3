From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.filelock: fix riscv64-linux build
Date: Sun, 27 Dec 2026 17:30:47 +0000
Message-ID: <608037.c8126269534@nixpkgs.nixlore.dev>
In-Reply-To: <608037@nixpkgs.nixlore.dev>
References: <608037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608037#issuecomment-8126269534
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227173047.jc2B96T0jk1Q0IFNREv_SN-PTmHf942TSXRRmtp3BKU@z>

Can you check if it works on staging? I submitted #601616 2 weeks ago against staging, and merged it 2 hours ago. One of the issues on my powerpc64-linux machine is basically the same thing that you're running into, timeout of 180 seconds was enough there.
