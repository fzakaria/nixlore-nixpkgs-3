From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 07:56:54 +0000
Message-ID: <25706.c301010045@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-301010045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still use the glibc resolver and not systemd-resolved, it will eventually also use the other nameserver from my experience. Do you have something in your .network files, which creates the 127.0.0.1 entry?
