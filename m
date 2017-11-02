From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Thu, 02 Nov 2017 03:28:47 +0000
Message-ID: <29250.c341307887@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-341307887
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, we should agree on what the guiding principles are. And assuming we agree that we should be giving the user the best possible experience with the least number of surprises, then anything that helps make things "Just Work" should be enabled.

The one key feature we need from pulseaudio is mixing for which we *will* need a piece of software for all the hardware that doesn't support hardware mixing. At this point in time, pulseaudio is that software. Of course if something better comes along that solves that problem, we should probably use that.

But not being able to play multiple streams is a no-go.
