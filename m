From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Sun, 10 Feb 2019 16:53:56 +0000
Message-ID: <55520.c462150681@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462150681
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I found some specifics, I think…

Ubuntu and Debian switched by mid-2016 (speaking of unstable repositories) for «newer» GPUs, apparently «newer» means 2007 and later. Fedora followed in January 2017.

Is it OK to just put a footnote in release notes and not even try recognising the 2007-and-older Intel GPUs?
