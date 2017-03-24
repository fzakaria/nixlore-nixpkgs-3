From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm fails to start on 17.03, master
Date: Fri, 24 Mar 2017 00:21:04 +0000
Message-ID: <24246.c288898908@nixpkgs.nixlore.dev>
In-Reply-To: <24246@nixpkgs.nixlore.dev>
References: <24246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24246#issuecomment-288898908
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wow that seems wrong. This is my first NixOS test (mostly looked to the lightdm test for inspiration) so I apologize if it does something silly that resulted in wasting your time.

It's no problem! I was actually very confused because on Hydra, the tests have a very constraining timeout window. I guess that doesn't apply if you run the tests locally? I couldn't find out how the timeouts are implemented...

In any case, this was actually unrelated to the Plasma problem in master, but this fix is in master and release now.
