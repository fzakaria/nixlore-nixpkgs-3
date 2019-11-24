From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix aarch64 build
Date: Sun, 24 Nov 2019 05:09:18 +0000
Message-ID: <74015.c557858568@nixpkgs.nixlore.dev>
In-Reply-To: <74015@nixpkgs.nixlore.dev>
References: <74015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74015#issuecomment-557858568
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires a libjack2 to build, which was fixed in #73779 and is currently in `staging`.
