From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Unable to attach disk on zfs pool since bump to 3.0.0
Date: Tue, 21 Feb 2017 06:13:32 +0000
Message-ID: <22823.c281254615@nixpkgs.nixlore.dev>
In-Reply-To: <22823@nixpkgs.nixlore.dev>
References: <22823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22823#issuecomment-281254615
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue with the same setup (libvirt vm using ZFS zvol as a virtio disk); your work-around also works for me (thanks for that).
