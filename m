From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tbs: updated to kernel-4.14
Date: Mon, 30 Apr 2018 08:21:44 +0000
Message-ID: <39389.c385337324@nixpkgs.nixlore.dev>
In-Reply-To: <39389@nixpkgs.nixlore.dev>
References: <39389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39389#issuecomment-385337324
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ck3d, I tested this with a TBS6981 (with the cx23885 chip) but no /dev/dvb devices are created. I tried configuring the firmware too, but I don't see any mention of it getting loaded in dmesg. Any idea what's going on?
