From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Fri, 22 Sep 2017 18:23:11 +0000
Message-ID: <29290.c331524260@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331524260
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant commenting out everything in `services.xserver` except the two lines you posted above. 

I believe I attempted to launch a TTY from xterm (I certainly have on most of these tests before simply holding down the power button), but should try again and circle back.

I was initially suspicious of those lines from journalctl as well, but (like many things in there) I have little idea what they mean.

As mentioned in the title of this issue, I noticed the change when switching from 16.09 to 17.03. Although, I do understand that's unlikely the cause and more likely a change that occurred simultaneously with it...for example a kernel update. I was under the impression that not specifying a kernel version keeps me up to date with the latest, but that appears not to be the case since my current build is using 4.9.6. I'll update it and circle back if the problem persists.
