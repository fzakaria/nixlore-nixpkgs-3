From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sat, 05 Jul 2014 14:26:37 +0000
Message-ID: <2865.c48087655@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48087655
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not for me (that's weird). I just double checked now, as I thought that maybe I missed it with my eyes. This time I grepped the journal for "setfacl" during nixos-rebuild switch. No hits. And to make sure the grepping worked, I ran "echo setfacl | systemd-cat" and verified that _that_ showed up in my filtered log output.
