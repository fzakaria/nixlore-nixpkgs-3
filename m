From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 11:58:18 +0000
Message-ID: <19029.c250146578@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250146578
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance that one of the two configuration options makes a difference:
extraConf="p2p_disabled=1"
driver="wext"

Just a guess.
