From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Smartcard Utils + Fix Daemon Expression
Date: Sat, 22 Mar 2014 15:46:54 +0000
Message-ID: <1997.c38354897@nixpkgs.nixlore.dev>
In-Reply-To: <1997@nixpkgs.nixlore.dev>
References: <1997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1997#issuecomment-38354897
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that my systemd change actually works around the bug encountered in #2000 by specifying a reader.conf to the daemon. However, your change is definitely necessary for building the package properly. This also explains why the error was being generated in the first place.
