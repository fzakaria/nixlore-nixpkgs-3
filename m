From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Tue, 04 Aug 2020 06:31:03 +0000
Message-ID: <63720.c668407093@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-668407093
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm unable to upgrade channels with Pi 4 (4GB), it seems that Trifecta's quickcheck tests take too much memory, or something. Maybe it would help to build a whole new image that's directly based on unstable, but it's seems hard because I don't have any other working Linux system at the moment. Perhaps I'll try doing that in Docker. Was there any pre-built images available yet though?
