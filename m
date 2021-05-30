From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 30 May 2021 16:21:03 +0000
Message-ID: <69414.c851025001@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-851025001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For systemd-nspawn only privileged users can create machines (IIRC). What exactly are you talking about? If you're talking about user namespacing (#67336), then yes, I actually have on my servers `PrivateUsers=yes` declared for each machine. If you're talking about unprivileged nspawn options then no, there are way too many (privileged) options we'd need to get this running.
