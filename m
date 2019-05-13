From: "asheshambasta" <asheshambasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Mon, 13 May 2019 08:02:19 +0000
Message-ID: <34603.c491717769@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-491717769
X-GitHub-Login: asheshambasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is also an issue for me. Enabling desktopManager.plasma5 has seem to had no effect for me.
In my case, Google chrome also seems to ignore the --force-device-scale-factor value. But the scaling doesn't get detected properly: the google chrome toolbars are comically large.
