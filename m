From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] tensorflow: re-enable build from source
Date: Wed, 26 Jun 2019 21:51:27 +0000
Message-ID: <63616.c506058827@nixpkgs.nixlore.dev>
In-Reply-To: <63616@nixpkgs.nixlore.dev>
References: <63616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63616#issuecomment-506058827
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some cleanup done.

@Profpatsch the bazel change ended up not being necessary here, since tensorflow sets its own toolchain. It may still be a good idea to fix up bazels default toolchain though. Unfortunately I couldn't figure out where the actual result ends up, so I couldn't verify my patches.
