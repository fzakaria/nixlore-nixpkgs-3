From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Smartcard Utils + Fix Daemon Expression
Date: Fri, 28 Mar 2014 14:25:57 +0000
Message-ID: <1997.c38924107@nixpkgs.nixlore.dev>
In-Reply-To: <1997@nixpkgs.nixlore.dev>
References: <1997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1997#issuecomment-38924107
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather keep it, seeing as the only reason pcscd works correctly is because $out/etc doesn't even exist. I believe we should be giving the daemon a proper configuration file anyway, even if it is empty.
