From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Sun, 19 Aug 2018 17:46:40 +0000
Message-ID: <44134.c414143641@nixpkgs.nixlore.dev>
In-Reply-To: <44134@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#issuecomment-414143641
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, one thing I'm not so sure about: Is it really a good idea have this under the `services.iperf3` instead of `services.iperf`?

Because the default iperf version is 3 already. I'm not sure about @teto's reasoning, but I'd be in favor of using `services.iperf`.
