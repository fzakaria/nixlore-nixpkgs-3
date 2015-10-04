From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Consul Startup Dependency
Date: Sun, 04 Oct 2015 18:03:50 +0000
Message-ID: <10192.c145370098@nixpkgs.nixlore.dev>
In-Reply-To: <10192@nixpkgs.nixlore.dev>
References: <10192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10192#issuecomment-145370098
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this just a problem with not waiting for some network devices that are
underspecified in NixOS?

On Sun, Oct 4, 2015, 03:34 lethalman notifications@github.com wrote:

> I think that's what the systemdDevices is for in that same line... what
> exact dependency should it have for you? udev-settle is quite generic and
> only run at boot time.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/10192#issuecomment-145335768.
