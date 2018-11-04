From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs service: Switch to simple unit instead of forking
Date: Sun, 04 Nov 2018 11:09:56 +0000
Message-ID: <49736.c435660568@nixpkgs.nixlore.dev>
In-Reply-To: <49736@nixpkgs.nixlore.dev>
References: <49736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49736#issuecomment-435660568
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp That's right. Note gluster may still be as confused as before about its own children, but at least with this patch, systemd knows correctly whether gluster is running or not.
