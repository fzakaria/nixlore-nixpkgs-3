From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No such interface 'org.freedesktop.DisplayManager.AccountsService
Date: Thu, 15 Nov 2018 14:51:35 +0000
Message-ID: <50330.c439066374@nixpkgs.nixlore.dev>
In-Reply-To: <50330@nixpkgs.nixlore.dev>
References: <50330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50330#issuecomment-439066374
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue and yes, all d-bus services including accounts-daemon are enabled.
`systemctl status accounts-daemon.service` shows no errors.
