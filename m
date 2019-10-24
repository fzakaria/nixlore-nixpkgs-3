From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/rust: Add target option
Date: Thu, 24 Oct 2019 15:01:33 +0000
Message-ID: <71899.c545960214@nixpkgs.nixlore.dev>
In-Reply-To: <71899@nixpkgs.nixlore.dev>
References: <71899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71899#issuecomment-545960214
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am curious how do you use this flag, given that our rustc expression does not allow set a target different from `stdenv.targetPlatform.config`.
