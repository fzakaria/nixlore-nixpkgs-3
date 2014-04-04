From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL on release-13.10
Date: Fri, 04 Apr 2014 14:12:03 +0000
Message-ID: <2124.c39568817@nixpkgs.nixlore.dev>
In-Reply-To: <2124@nixpkgs.nixlore.dev>
References: <2124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2124#issuecomment-39568817
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same results with ati_unfree on master. Everything non opengl including
opencl processing works.
On Apr 4, 2014 3:06 PM, "Vladimír Čunát" notifications@github.com wrote:

> Just running glxinfo or glxgears results into a segfault inside glibc
> (dmesg claims).
> 
> Config: today's 13.10 channel, i686-linux, nouveau.
> 
> I expect to look at it myself soon.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/2124
> .
