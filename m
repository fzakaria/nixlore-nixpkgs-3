From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No space left on device" running out of Inodes on server
Date: Tue, 11 Feb 2020 17:12:40 +0000
Message-ID: <79109.c584744504@nixpkgs.nixlore.dev>
In-Reply-To: <79109@nixpkgs.nixlore.dev>
References: <79109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79109#issuecomment-584744504
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it depends on individual usage patterns - for example I've recently updated my armv7 Novena which was running 18.03 and I wouldn't want it to gc older generations automatically (they were 2y old).

But I didn't quite realize it would be only used when `nix.gc.automatic` is enabled so it might be a reasonable default after all, maybe file a PR?
