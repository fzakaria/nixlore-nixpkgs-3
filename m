From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.vlans fails to bring up interfaces at boot (RTNETLINK answers: Network is down)
Date: Thu, 02 Aug 2018 20:16:49 +0000
Message-ID: <28620.c410054331@nixpkgs.nixlore.dev>
In-Reply-To: <28620@nixpkgs.nixlore.dev>
References: <28620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28620#issuecomment-410054331
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is intermittent for me, so it's difficult to say for sure. I can reboot 5 times in a row successfully and then fail 3 times in a row, which is roughly what happened when I tried to reproduce this now.

With #44347 applied to NixOS 18.03 it worked every time, when rebooting about 10 times... today anyway. Rolling back pre-patch I got it to fail again after just a couple of attempts.
