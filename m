From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: unstable-2019-03-07 -> unstable-2019-05-03
Date: Wed, 15 May 2019 12:12:09 +0000
Message-ID: <61477.c492628500@nixpkgs.nixlore.dev>
In-Reply-To: <61477@nixpkgs.nixlore.dev>
References: <61477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61477#issuecomment-492628500
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must admit I didn't check execution in detail, just that the binaries run at all. I wanted to play around with Anbox, but found the build broken, so I fixed that first. I figured if it turns out to be broken at runtime, I could make a separate issue for that, since fixing the build is already an improvement regardless. Should you want to test it in more detail, I believe the module mentioned is the best way. If you'd rather not change your configuration, you can just read through the module to see what steps it takes.
