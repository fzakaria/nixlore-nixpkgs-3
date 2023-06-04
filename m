From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager doesn't save config
Date: Sun, 04 Jun 2023 06:20:23 +0000
Message-ID: <67736.c1575418962@nixpkgs.nixlore.dev>
In-Reply-To: <67736@nixpkgs.nixlore.dev>
References: <67736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67736#issuecomment-1575418962
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I met this problem and found this.
Setting `programs.dconf.enable` to true can make it work.
But it seems there's some context missing in this thread, and I' wondering is there any solution to avoid manually enable `dconf` while using this kind of packages?
