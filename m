From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Tue, 06 Jan 2015 20:49:49 +0000
Message-ID: <5583.c68931172@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-68931172
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you experience those issues, does `dmsg` show anything afterwards? Alternatively, does `journalctl -u display-manager-start -b` show anything strange?

I experienced somewhat similar issues on #5272... although, now that I look into it, my problem seems to have happened before the commit you mentioned was commited / authored.
