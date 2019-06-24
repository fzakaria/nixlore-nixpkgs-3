From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd state directory issue
Date: Mon, 24 Jun 2019 01:29:21 +0000
Message-ID: <63688.c504808336@nixpkgs.nixlore.dev>
In-Reply-To: <63688@nixpkgs.nixlore.dev>
References: <63688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63688#issuecomment-504808336
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your stateVersion was 19.03, then I guess the activation script should have been triggered. I don't think you should touch stateVersion in any way. If you didn't and this still happened, then its a bug I think.
