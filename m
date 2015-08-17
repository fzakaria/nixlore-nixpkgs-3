From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxWrapper: switch to GStreamer 1.0
Date: Mon, 17 Aug 2015 18:20:50 +0000
Message-ID: <9293.c131916012@nixpkgs.nixlore.dev>
In-Reply-To: <9293@nixpkgs.nixlore.dev>
References: <9293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9293#issuecomment-131916012
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the firefox binary from the current `master` branch on two machines: on my desktop, it works fine. On my laptop, however, audio does not work. Reverting to an older binary fixes the issue. I'm not sure what to make of it.
