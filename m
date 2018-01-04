From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc is broken on armv7l-linux
Date: Thu, 04 Jan 2018 01:08:54 +0000
Message-ID: <33403.c355172475@nixpkgs.nixlore.dev>
In-Reply-To: <33403@nixpkgs.nixlore.dev>
References: <33403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33403#issuecomment-355172475
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's this commit: 0f5c80463176f7b146e8ef1943a3bbd61d4cbaf0

I reverted just the gcc-6 bit in my local repo and gcc-6.4 is building fine now.

/cc @Ericson2314
