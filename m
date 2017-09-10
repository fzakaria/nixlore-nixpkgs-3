From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Predictable interface names changed in Qemu VMs
Date: Sun, 10 Sep 2017 15:09:27 +0000
Message-ID: <29197.c328348827@nixpkgs.nixlore.dev>
In-Reply-To: <29197@nixpkgs.nixlore.dev>
References: <29197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29197#issuecomment-328348827
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do interface names starting with "enp" still exist with the newer systemd?
If not we could (in addition to the big fat warning) implement an assertion stopping users from bricking their systems (we all know that not every one studies the release notes as carefully as they should ;) )
