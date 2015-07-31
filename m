From: "Maxdamantus" <Maxdamantus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: Fix XKB_BINDIR usage.
Date: Fri, 31 Jul 2015 09:17:04 +0000
Message-ID: <8993.c126619151@nixpkgs.nixlore.dev>
In-Reply-To: <8993@nixpkgs.nixlore.dev>
References: <8993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8993#issuecomment-126619151
X-GitHub-Login: Maxdamantus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested that I can now actually run Xorg, yes. I haven't tried the NixOS invocation of it, but it includes the same workaround, just not in a place in a loop that might be called 0 or more times.
