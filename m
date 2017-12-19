From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: support testing user units
Date: Tue, 19 Dec 2017 14:59:26 +0000
Message-ID: <32845.c352782970@nixpkgs.nixlore.dev>
In-Reply-To: <32845@nixpkgs.nixlore.dev>
References: <32845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32845#issuecomment-352782970
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid any breaks I just checked some tests: the one I described above, the rabbitmq test and the statsd test (all of them use the `waitForUnit` API)
