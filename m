From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a bindAttrs to lib
Date: Tue, 26 Mar 2019 19:17:50 +0000
Message-ID: <58205.c476807479@nixpkgs.nixlore.dev>
In-Reply-To: <58205@nixpkgs.nixlore.dev>
References: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205#issuecomment-476807479
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the diff it looks like the `bindAttrs` implementation could actually be faster.

I wonder if `bindAttrs` might benefit from being a builtin?
