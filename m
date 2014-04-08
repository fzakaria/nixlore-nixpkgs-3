From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Tue, 08 Apr 2014 19:40:11 +0000
Message-ID: <2159.c39892395@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39892395
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that doesn't look nice indeed.

Anyway, it seems there is some decision to remove unfree stuff by default.
https://github.com/NixOS/nixpkgs/issues/2134#issuecomment-39885950
Although that discussion was started because of non-redistributable struff, not unfree in general.

Can you take out the conditional license change? I don't think that's correct.
I'll merge the rest after that.
