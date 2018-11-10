From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Sat, 10 Nov 2018 19:27:54 +0000
Message-ID: <49515.c437613466@nixpkgs.nixlore.dev>
In-Reply-To: <49515@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-437613466
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clefru I took your change made a small fixup: https://github.com/corngood/nixpkgs/commit/d3c322116e624597722699b563cb870ea0da33a8

It's just ignoring tools/emulator and linking to emulator/emulator instead.

The emulator starts up fine for me now, but I haven't tested it a whole lot.
