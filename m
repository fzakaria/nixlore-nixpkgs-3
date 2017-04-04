From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Tue, 04 Apr 2017 01:53:09 +0000
Message-ID: <24563.c291370306@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-291370306
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this.  It was working in 2839b101, and is broken in 08c87eed.  Notably, in the working 2839b101, there is no "Power Management Service" listed in "Startup and Shutdown".

Another symptom appears to be that suspend doesn't work: the Ctrl-Alt-Del "leave" screen does not list "suspend" as an option, and pressing the power button initiates a shutdown rather than a suspend.
