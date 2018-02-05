From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS umount errors during shutdown
Date: Mon, 05 Feb 2018 10:58:05 +0000
Message-ID: <34616.c363050902@nixpkgs.nixlore.dev>
In-Reply-To: <34616@nixpkgs.nixlore.dev>
References: <34616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34616#issuecomment-363050902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errno is quite strange. EBUSY should be returned if mysql is still accessing the device.
