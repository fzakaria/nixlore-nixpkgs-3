From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome2.zenity: Add docbook_xml_dtd_412 to prevent build failure
Date: Sun, 25 Mar 2018 19:41:38 +0000
Message-ID: <37005.c375997366@nixpkgs.nixlore.dev>
In-Reply-To: <37005@nixpkgs.nixlore.dev>
References: <37005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37005#issuecomment-375997366
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense that hydra runs with sandboxing. I was unaware of the nondeterminism during patching issue. Is there a ticket for that?

I wonder if these other CI build failures I'm looking at are from that issue. The whole goal behind this this non-hydra, nearly from scratch, CI is to uncover different issues than hydra. Which is nice idea, but chasing these down is complicated by non-determinism in some builds.
