From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools fails to compile on nixos-unstable
Date: Mon, 04 Apr 2016 09:56:47 +0000
Message-ID: <14436.c205222260@nixpkgs.nixlore.dev>
In-Reply-To: <14436@nixpkgs.nixlore.dev>
References: <14436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14436#issuecomment-205222260
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to gtkmm being bumped, we also need to bump open-vm-tools: https://github.com/vmware/open-vm-tools/releases
