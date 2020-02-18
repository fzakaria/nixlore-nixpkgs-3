From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.5.2 -> 2.5.3
Date: Tue, 18 Feb 2020 19:38:11 +0000
Message-ID: <79535.c587720711@nixpkgs.nixlore.dev>
In-Reply-To: <79535@nixpkgs.nixlore.dev>
References: <79535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79535#issuecomment-587720711
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems to be one that that times out, sometimes. I tried building it several times locally and when my system was idling, the test completed successfully, but didn't when my machine was under load.

Maybe we can adjust the timeout somehow?
