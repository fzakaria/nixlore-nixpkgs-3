From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd automounts to support a client using NFS over wifi
Date: Tue, 11 Jul 2017 16:35:50 +0000
Message-ID: <27219.c314501177@nixpkgs.nixlore.dev>
In-Reply-To: <27219@nixpkgs.nixlore.dev>
References: <27219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27219#issuecomment-314501177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalled processes because of an unavailable network is inherent with NFS. I would not recommend to use unreliable networks + NFS in general. Modern file manager like dolphin/nautilus supports protocols like `sftp` or `smb` nativly.
