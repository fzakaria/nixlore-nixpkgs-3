From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_firmware-linux-nonfree:_2017-10-09-iwlwifi-fw-2?= =?utf-8?q?017-11-03_->_2017-12-0=E2=80=A6?=
Date: Wed, 13 Dec 2017 21:54:59 +0000
Message-ID: <32645.c351537469@nixpkgs.nixlore.dev>
In-Reply-To: <32645@nixpkgs.nixlore.dev>
References: <32645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32645#issuecomment-351537469
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching to 4.13/14 I had the problem that I could not enable Bluetooth and WLAN at the same time. If both were enabled at the same time, the Bluetooth connection always got lost.
The following upstream bug report describes everything: https://bugzilla.kernel.org/show_bug.cgi?id=197147
The bug was fixed in the upstream Linux firmware repository.
