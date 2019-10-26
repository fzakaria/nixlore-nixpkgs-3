From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdfview: hardcode qmake files
Date: Sat, 26 Oct 2019 06:58:32 +0000
Message-ID: <71887.c546576785@nixpkgs.nixlore.dev>
In-Reply-To: <71887@nixpkgs.nixlore.dev>
References: <71887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71887#issuecomment-546576785
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I did try locally and I could build it with the escape, but it does fail on Hydra... Reverted in 614cf5d00aa87587a9869bfeb0b78ad3f07563b2 anyway.

I was sure similar situation were solved with make flags array trickery (without a shell hook) but..
