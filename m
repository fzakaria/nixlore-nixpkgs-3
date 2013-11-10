From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa: bump 1.0.26 -> 1.0.27
Date: Sun, 10 Nov 2013 20:05:03 +0000
Message-ID: <1198.c28159121@nixpkgs.nixlore.dev>
In-Reply-To: <1198@nixpkgs.nixlore.dev>
References: <1198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1198#issuecomment-28159121
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hoping this will fix SPDIF output on my system, as this page suggests ( http://www.gossamer-threads.com/lists/mythtv/users/549703?do=post_view_threaded ):

```
> > There was also a change to ALSA in kernel 3.8 which broke S/PDIF. It 
> > was about device numbering or something. It was broken in favor of 
> > fixing HDMI sound, but I think a newer version of alsa-lib can fix it, 
> > but you'd need to re-scan in myth. It may not solve your problem, but 
> > it might be something worth exploring. 
```
