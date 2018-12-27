From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Thu, 27 Dec 2018 17:15:20 +0000
Message-ID: <52453.c450194040@nixpkgs.nixlore.dev>
In-Reply-To: <52453@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#issuecomment-450194040
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support of LibAV dropped.

Due to HandBrake having a lot of out-of-tree patches: [folder](https://github.com/HandBrake/HandBrake/tree/master/contrib).

Many of them seem like a good quality improvements. Some of them go upstream, some not.
It is not possible to track all their patches, and if we do - it would be essentially their bundle in the closure.

Some sort of official internal build instructions are:
1. https://github.com/HandBrake/HandBrake/blob/master/pkg/linux/flatpak/fr.handbrake.ghb.json
2. https://github.com/flathub/fr.handbrake.ghb/blob/master/fr.handbrake.ghb.json

External build extructions: https://handbrake.fr/docs/en/1.2.0/developer/build-linux.html
