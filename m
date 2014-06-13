From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Fri, 13 Jun 2014 04:33:26 +0000
Message-ID: <2821.c45975064@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45975064
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No and no. There are things that come close, using things like MAC address or system time, but they aren't guaranteed unique and their power comes from the centralized data (UTC is a world standard and MAC addresses are unique per manufacturer). But they definitely don't work in this case, because they need lots of data bits and here we only have 32.
