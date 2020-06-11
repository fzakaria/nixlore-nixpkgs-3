From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sound Open Firmware support, sof-firmware: init at 1.4.2, update kernel config
Date: Thu, 11 Jun 2020 15:31:54 +0000
Message-ID: <86168.c642738846@nixpkgs.nixlore.dev>
In-Reply-To: <86168@nixpkgs.nixlore.dev>
References: <86168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86168#issuecomment-642738846
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the reason for the removal is discussed in https://github.com/thesofproject/linux/pull/1780#issuecomment-585064681, basically just make sure to keep the common hdmi module enabled and all is well.
