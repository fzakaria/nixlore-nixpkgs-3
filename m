From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --clipboard terminates silently
Date: Wed, 18 Sep 2019 09:33:38 +0000
Message-ID: <65542.c532605073@nixpkgs.nixlore.dev>
In-Reply-To: <65542@nixpkgs.nixlore.dev>
References: <65542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65542#issuecomment-532605073
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos module is executing `"${config.boot.kernelPackages.virtualboxGuestAdditions}/bin/VBoxClient-all`. Maybe try to kill all the VBoxClient processes, run that command directly and report the outputs?
