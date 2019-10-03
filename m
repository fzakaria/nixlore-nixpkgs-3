From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: blueman does not work: Unable to load plugin module NMDUNSupport, Unit blueman-mechanism.service not found
Date: Thu, 03 Oct 2019 08:46:17 +0000
Message-ID: <69555.c537850326@nixpkgs.nixlore.dev>
In-Reply-To: <69555@nixpkgs.nixlore.dev>
References: <69555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69555#issuecomment-537850326
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run 19.09.git.810a568 (which includes #69434 and #70149) on my machine and I still have the same issue, blueman-mechanism.service is not found.
I added package blueman also into services.dbus.packages.
