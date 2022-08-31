From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 31 Aug 2022 13:51:51 +0000
Message-ID: <73095.c1232968192@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-1232968192
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I have zfs on 2 machines, I simply don't know enough to be able to say anything remotely intelligent about your case. You could try having `zfs-import-cache` do `wants = [ "whatever-devices" ];` and see if that does the trick. But obviously testing in production this way, isn't great.
