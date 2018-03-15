From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Thu, 15 Mar 2018 04:35:52 +0000
Message-ID: <32588.c373258258@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-373258258
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I am now able to boot with master's HEAD using

~~~~
  boot.initrd.postDeviceCommands = "sleep 1s";
~~~~
