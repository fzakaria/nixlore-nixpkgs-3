From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix aarch64 build
Date: Tue, 26 Nov 2019 01:15:50 +0000
Message-ID: <74015.c558414087@nixpkgs.nixlore.dev>
In-Reply-To: <74015@nixpkgs.nixlore.dev>
References: <74015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74015#issuecomment-558414087
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That wouldn't have been necessary, I think, since chromium doesn't have any downstream. Or is this an aarch64-specific thing?

I went from the recommendation earlier in the thread. There's no real advantage in putting it onto master before staging merges since it depends on the libjack2 fixes in staging.
