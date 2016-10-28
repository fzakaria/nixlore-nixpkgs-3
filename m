From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Server no longer starts up
Date: Fri, 28 Oct 2016 15:34:36 +0000
Message-ID: <19930.c256952927@nixpkgs.nixlore.dev>
In-Reply-To: <19930@nixpkgs.nixlore.dev>
References: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930#issuecomment-256952927
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking gdm is preferable to breaking everything else, though. If gdm can't be made to work without breaking everything else, that's a gdm problem and ought to be treated as such. Some of us don't use or care about gdm, gnome, wayland, or what have you.
