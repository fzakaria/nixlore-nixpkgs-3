From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 16:51:50 +0000
Message-ID: <18981.c249628143@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249628143
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip and the quick reply!

It could very well be either of those things you mention, I suppose.

The power key will not suspend after these additions although the systemd-logind.service was restarted. Do I need to reboot?

Do you have any ideas what files may be affected? Then I can try to do git diff between 16.03 and 16.09 for those files.
