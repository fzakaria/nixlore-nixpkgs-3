From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Fri, 12 Dec 2014 19:21:04 +0000
Message-ID: <5101.c66821097@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-66821097
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks like i have to stop X before switching. If i do that i get this bug: https://bugzilla.kernel.org/show_bug.cgi?id=55311 screen goes black and this in dmes `i915: switched off`. If i update to anything newer than stable kernel, firmwares are not found when `hardware.enableAllFirmware = true;`, any idea?
