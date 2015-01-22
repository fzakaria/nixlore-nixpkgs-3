From: "axfelix" <axfelix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop doesn't work out of the box
Date: Thu, 22 Jan 2015 16:24:19 +0000
Message-ID: <5424.c71048104@nixpkgs.nixlore.dev>
In-Reply-To: <5424@nixpkgs.nixlore.dev>
References: <5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5424#issuecomment-71048104
X-GitHub-Login: axfelix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue on my new Dell Venue 11 Pro -- it completes the calibration run but it doesn't seem to actually save anything to the saved_parameters.powertop file, probably because when I try to exit I get the same corrupted double-linked list error (I get a different memory address after enabling msr but that doesn't fix it) and I have to close the terminal window as it won't respond to ^C. Would love to see this fixed since powertop is by far the most painless way to set up good battery settings on Linux nowadays!
