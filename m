From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In 18.03 (beta), a terminal is spawn at startup with lightdm
Date: Tue, 13 Mar 2018 21:32:48 +0000
Message-ID: <36931.c372825928@nixpkgs.nixlore.dev>
In-Reply-To: <36931@nixpkgs.nixlore.dev>
References: <36931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36931#issuecomment-372825928
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Thanks ! Indeed after disabling  xterm with `services.xserver.desktopManager.xterm.enable = false;` it works as expected.

Shall I close this issue ?
