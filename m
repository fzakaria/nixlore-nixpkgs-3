From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: 2.7.16 -> 2.7.17
Date: Sun, 20 Oct 2019 16:49:52 +0000
Message-ID: <71431.c544269845@nixpkgs.nixlore.dev>
In-Reply-To: <71431@nixpkgs.nixlore.dev>
References: <71431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71431#issuecomment-544269845
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I didn't see your message. I pushed a similar change to this PR except it doesn't replace `cflags = cflags + ' ' + os.environ['CFLAGS']` with `cflags = os.environ['CFLAGS']`
