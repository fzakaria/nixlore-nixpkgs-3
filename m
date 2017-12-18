From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_firmware-linux-nonfree:_2017-10-09-iwlwifi-fw-2?= =?utf-8?q?017-11-03_->_2017-12-0=E2=80=A6?=
Date: Mon, 18 Dec 2017 03:59:28 +0000
Message-ID: <32645.c352320383@nixpkgs.nixlore.dev>
In-Reply-To: <32645@nixpkgs.nixlore.dev>
References: <32645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32645#issuecomment-352320383
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this did not help me. I have tested 4.14 with two routers so far, one 802.11n and Linksys WRT54GL (802.11g), and the latter continues to keep loosing connectivity (while OS still thinks that it is connected). This made me revert to Linux 4.9, without such issue. I guess I'll have to report this upstream.
