From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running pkexec without a graphical agent fails even with falling back onto pkttyagent - polkit-agent-helper-1: error response to PolicyKit daemon: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: No session for cookie
Date: Mon, 24 Jun 2024 15:59:03 +0000
Message-ID: <18012.c2186907823@nixpkgs.nixlore.dev>
In-Reply-To: <18012@nixpkgs.nixlore.dev>
References: <18012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18012#issuecomment-2186907823
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be resolved in the current development branch of polkit [polkit-org/polkit#423](https://github.com/polkit-org/polkit/pull/423) though that is not contained in any release yet.

https://github.com/NixOS/nixpkgs/pull/322207
