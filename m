From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Bazel building the Bazel java-tutorial out of the box
Date: Sun, 03 May 2020 23:23:01 +0000
Message-ID: <86410.c623200446@nixpkgs.nixlore.dev>
In-Reply-To: <86410@nixpkgs.nixlore.dev>
References: <86410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86410#issuecomment-623200446
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the Bazel Java tutorial tries to automatically download a Java distribution. That’s a degenerate case of course, and the downloaded Java compiler won’t run on NixOS.
If that’s the case there’s not much we can do here, upstream makes a wrong assumption “every system can execute arbitrary executables downloaded from the internet”.

Can you link the `WORKSPACE` file of the tutorial? Then I can give more insight.
