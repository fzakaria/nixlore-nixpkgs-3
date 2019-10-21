From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcutl fails to evaluate
Date: Mon, 21 Oct 2019 15:52:55 +0000
Message-ID: <71544.c544579607@nixpkgs.nixlore.dev>
In-Reply-To: <71544@nixpkgs.nixlore.dev>
References: <71544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71544#issuecomment-544579607
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is indeed my change. I'll revert it ASAP to unbreak Darwin.

I could eval and build on x86 when testing it.. So `builtins.match` has a different behavior on different platforms or ..?!
