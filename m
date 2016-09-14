From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Wed, 14 Sep 2016 05:54:55 +0000
Message-ID: <18209.c246913584@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246913584
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Sep 14, 2016 at 7:49 AM Reno Reckling notifications@github.com
wrote:

> @wmertens https://github.com/wmertens Not sure about the keyboard
> tests, but could it be possible that the system is under high load/swapping
> and 1 minute might just not be enough?
> I would like to add timestamps to the log output to see how long it
> actually takes from keypress to its recognition.
> 
> Yes, timestamps would be great, I have a script that adds prefixes to
> stdout and stderr but keeps them interleaved, should not be hard to also
> add time deltas. Anyone opposed?
> 
> In general, would it be possible to attach vnc or something to qemu and do
> a screen recording of the test? I would like to see a tab in hydra to show
> me a video of the failed test session.
> 
> ¯_(ツ)_/¯ dunno
