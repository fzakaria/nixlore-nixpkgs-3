From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 07:47:02 +0000
Message-ID: <20807.c263805510@nixpkgs.nixlore.dev>
In-Reply-To: <20807@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#issuecomment-263805510
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I changed the code to address all of your suggestions.

I tried appending the install scripts with ++ like you suggested, but after some tweaking I decided that the inline multi-line string `''` rather than `"` was the most aesthetically pleasing option. This matches what was already there, and solves the escaping problems I had. With ++ I would have been tempted to make a train of concatenations so I decided against it.
