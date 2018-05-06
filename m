From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while starting bluetooth service
Date: Sun, 06 May 2018 18:47:43 +0000
Message-ID: <39937.c386903225@nixpkgs.nixlore.dev>
In-Reply-To: <39937@nixpkgs.nixlore.dev>
References: <39937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39937#issuecomment-386903225
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you all for helping me.
`hardware.bluetooth.powerOnBoot = true;` and dumping the `bluetooth-device` solved the problem.
