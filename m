From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Fri, 03 Jun 2016 13:32:10 +0000
Message-ID: <15632.c223579426@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-223579426
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause seems to be that kde can't handle keyboard layouts well anymore. I tried my config in a vm, removing the option services.xserver.layout = "gb,se"; When I remove it everything starts faster, and I don't get glitches on plasma panels.

Removing this option, but then setting this from kde I get same symptoms when I logon.
