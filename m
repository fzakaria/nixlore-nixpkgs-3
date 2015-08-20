From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HTML5 video display frequently freezes after recent updates
Date: Thu, 20 Aug 2015 17:01:09 +0000
Message-ID: <9304.c133076898@nixpkgs.nixlore.dev>
In-Reply-To: <9304@nixpkgs.nixlore.dev>
References: <9304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9304#issuecomment-133076898
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it should be easy enough to unrevert those commits. However I had
reproducible issues with gstreamer-1 and Firefox that went away when I
removed it. Maybe this is a two part issue.

On Thu, Aug 20, 2015, 03:41 Peter Simons notifications@github.com wrote:

> Issue still exists in ac8f239
> https://github.com/NixOS/nixpkgs/commit/ac8f2391f322e5c058dd08b8911d18c1e19fbcd9,
> which has Firefox 40.0.2, but it's occurring much more rarely than before.
> Not sure what this means. I reckon, the reason for these freezes is
> Firefox's new HTML5 video player; I don't think gstreamer-1 had anything to
> do with it.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9304#issuecomment-132969394.
