From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: systemd couldn't unmount NFS mount
Date: Sun, 20 Mar 2016 23:01:29 +0000
Message-ID: <2377.c199056035@nixpkgs.nixlore.dev>
In-Reply-To: <2377@nixpkgs.nixlore.dev>
References: <2377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2377#issuecomment-199056035
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd is going to kill all those processes before unmounting so that's not going to be an issue here. If you can reproduce the issue of systemd not unmounting during shutdown I will re-open the issue.
