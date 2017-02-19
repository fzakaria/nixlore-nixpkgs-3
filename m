From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 3.2.9 -> 3.4.1
Date: Sun, 19 Feb 2017 19:59:43 +0000
Message-ID: <22050.c280944198@nixpkgs.nixlore.dev>
In-Reply-To: <22050@nixpkgs.nixlore.dev>
References: <22050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22050#issuecomment-280944198
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting the segfault on darwin after the update. I suggest forking the package in two where mongodb_3_2 is the default and mongodb_3_4 the new one that only works on linux.
