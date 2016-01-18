From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: Backport of fglrx fixes from testing
Date: Mon, 18 Jan 2016 20:31:39 +0000
Message-ID: <12418.c172646389@nixpkgs.nixlore.dev>
In-Reply-To: <12418@nixpkgs.nixlore.dev>
References: <12418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12418#issuecomment-172646389
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. My bad. Just becoming a little impatient because I started a new job today and knew I would not have the time to follow up on the changes needed to get this merged quickly.
All good points from vcunat.
I do want this merged but not as is.

I am testing removing the gpl symbol patch in my tree with a developer switch which allows you to apply it using subsituteInPlace or sed so that it is possible to debug the kernel fully if you are a developer but the ability will not be enabled by default.

The sed patch I am a little unsure about yet but I am thinking about it.

Apologies for my knee jerk reaction to the merge. I will do a better job. I think I was just burned out a little bit. So I can't be as active as I have been the last two weeks but I will try to get this patch into shape. Hopefully by the weekend but due to new work commitments I cannot promise it will be quick.
