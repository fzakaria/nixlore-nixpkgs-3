From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 01 Feb 2017 21:42:23 +0000
Message-ID: <22241.c276791733@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276791733
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plchldr There are no custom kernel configs, so it's just compiling it because it's not in the cache any more.  If we did merge this it would get cached again.

You mentioned trying this driver with 4.4 and it didn't work, right?

I really don't know what's going on with your colours, or all the EDID errors.  I've talked to some Arch and Gentoo people about this driver, and I haven't heard of anything like that, but I'm not sure if any of them have Polaris.

Do you have another display you can test?  Other than that, maybe make sure the firmware it's loading is actually symlinked to amdgpu-pro and not just the upstream one?
