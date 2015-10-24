From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Sat, 24 Oct 2015 17:36:57 +0000
Message-ID: <9993.c150836260@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-150836260
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that was my mistake. 6000 was the fps rate for the rotating cube. The gears do not show the number, and I am not by that computer now to check. Can you please confirm that your CPU usage also goes to almost 100% when you run any of those tests? Shouldn't the CPU stay relatively idle when the simulation is hardware rendered on the GPU? That is what causes my doubts...
