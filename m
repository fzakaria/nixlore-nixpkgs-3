From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Predictable interface names changed in Qemu VMs
Date: Tue, 19 Sep 2017 15:21:13 +0000
Message-ID: <29197.c330574684@nixpkgs.nixlore.dev>
In-Reply-To: <29197@nixpkgs.nixlore.dev>
References: <29197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29197#issuecomment-330574684
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by  https://github.com/NixOS/nixpkgs/commit/5ac00265a8ef7dd2f3e1bd00aa1b17b5779b8633 

According to https://github.com/systemd/systemd/blob/master/src/udev/udev-builtin-net_id.c#L41-L42 the naming is based on `hotplug slot index number`.
