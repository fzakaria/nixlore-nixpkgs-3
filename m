From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Tue, 02 Oct 2018 11:44:53 +0000
Message-ID: <42053.c426243253@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-426243253
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've figured it out at last. The code from https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-425570100 works after I applied 1af8f3a980bb8ac92f5c09ac23cca4781571bcd1 and manually ran

    # dconf update

as `root` in the newly booted (or switched) system. I'm now trying to simplify matters further. I'll report my progress once I know more.
