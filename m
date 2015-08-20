From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HTML5 video display frequently freezes after recent updates
Date: Thu, 20 Aug 2015 10:41:25 +0000
Message-ID: <9304.c132969394@nixpkgs.nixlore.dev>
In-Reply-To: <9304@nixpkgs.nixlore.dev>
References: <9304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9304#issuecomment-132969394
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue still exists in ac8f239, which has Firefox 40.0.2, but it's occurring much more rarely than before. Not sure what this means. I reckon, the reason for these freezes is Firefox's new HTML5 video player; I don't think gstreamer-1 had anything to do with it.
