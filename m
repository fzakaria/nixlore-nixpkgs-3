From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Fri, 27 Mar 2020 00:10:36 +0000
Message-ID: <74736.c604749525@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-604749525
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't have a display manager - I think that setting `services.xserver.desktopManager.xterm.enable = true` may fix this.
