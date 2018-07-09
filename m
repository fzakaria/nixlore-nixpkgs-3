From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Mon, 09 Jul 2018 19:25:00 +0000
Message-ID: <43087.c403592480@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-403592480
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange to me the problem occurs for me on master-ish--same double-free AFAICT-- but is fixed by either this PR or #43123.  In neither situation do I have the connection editor open, although the dialog does display briefly (it always has for me, including on 18.03 and earlier).

I do tend to issue `nm c up uiuc` to initiate my VPN connection (named 'UIUC' for reasons that I'm sure are very mysterious :D), don't know if that matters?

Hope this helps...

(I do have nm-applet running, but not the connection editor, FWIW)
