From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Mon, 25 Apr 2022 09:24:13 +0000
Message-ID: <87909.c1108314872@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1108314872
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've made an updated version of this and am now testing `release-small` on the aarch64 hydra instance I have lying around - we'll see how this goes. (On my `always-cross-test` branch for the moment - will move to this PR once I know it's not obviously broken.)
