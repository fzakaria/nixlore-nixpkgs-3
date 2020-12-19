From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Sat, 19 Dec 2020 22:57:17 +0000
Message-ID: <71283.c748536469@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-748536469
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using something very similar to @6AA4FD config but with musnix (limits and plugin paths). AFAICT the main roadblock seems to be that the current jack/-session service should be run under the user and not as a system service in order to get pulse interop. At any rate this way I was able to wire through `rakarrack` using `cadence` "catia".
