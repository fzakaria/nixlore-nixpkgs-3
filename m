From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.12.25 -> 0.13.4
Date: Fri, 27 May 2016 21:34:49 +0000
Message-ID: <15730.c222258303@nixpkgs.nixlore.dev>
In-Reply-To: <15730@nixpkgs.nixlore.dev>
References: <15730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15730#issuecomment-222258303
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair point, thanks for noticing. I'll investigate over the weekend if no one else beats me to it.

On May 27, 2016 4:26:15 PM EDT, Robert Helgesson notifications@github.com wrote:

> I cherry-pick this into 16.03 and now run it on my system. Works great.
> Many thanks!
> 
> My one concern is that the only binary installed by the new 0.13.4
> package seems to be `synclient` while the old 0.12 synclient package
> installed several binaries:
> 
> ```
> rycee@beta:~$ ls
> /nix/store/fdamfamfnr1bqpl723jn8d2k6rjbnb06-go1.5-syncthing-v0.12.19-bin/bin
> stcompdirs  stfileinfo    stindex    stwatchfile
> stevents    stfinddevice  stsigtool  syncthing
> ```
> 
> I've never knowingly used these other binaries but perhaps they are
> expected by somebody?
> 
> ---
> 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/15730#issuecomment-222245197
