From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Wed, 14 Sep 2016 05:49:30 +0000
Message-ID: <18209.c246912877@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-246912877
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Not sure about the keyboard tests, but could it be possible that the system is under high load/swapping and 1 minute might just not be enough?
I would like to add timestamps to the log output to see how long it actually takes from keypress to its recognition.
In general, would it be possible to attach vnc or something to qemu and do a screen recording of the test? I would like to see a tab in hydra to show me a video of the failed test session.
