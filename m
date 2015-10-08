From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox VMs cause hard lockups with linux 3.18(?)
Date: Thu, 08 Oct 2015 07:19:22 +0000
Message-ID: <9912.c146441378@nixpkgs.nixlore.dev>
In-Reply-To: <9912@nixpkgs.nixlore.dev>
References: <9912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9912#issuecomment-146441378
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running a day now with virtualbox 5.0.4/.6 and linux 4.2. No issues.

However, there was some fiddling needed to get the VMs running again after this hickup. They were in "Aborted" state and wouldn't start at all. It seemed creating a new VM (re-using the disk image) "unlocked" the VMs. Another way seemed to be changing the system type to something different (or just back and forth). Your VM -> Settings -> General -> Version.

Weird...
