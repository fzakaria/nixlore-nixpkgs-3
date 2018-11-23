From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-emoji: 2018-04-24-pistol-update -> 2018-08-10-unicode11
Date: Fri, 23 Nov 2018 23:41:29 +0000
Message-ID: <50969.c441330192@nixpkgs.nixlore.dev>
In-Reply-To: <50969@nixpkgs.nixlore.dev>
References: <50969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50969#issuecomment-441330192
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding licensing:

> Emoji fonts (under the fonts subdirectory) are under the SIL Open Font License, version 1.1.
Tools and most image resources are under the Apache license, version 2.0. 

So it should be ` license = licenses.ofl;` or ` license = with licenses; [ ofl asl20 ];`
