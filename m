From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: upgrade to 20.0.0
Date: Tue, 07 Apr 2020 13:48:24 +0000
Message-ID: <83080.c610397465@nixpkgs.nixlore.dev>
In-Reply-To: <83080@nixpkgs.nixlore.dev>
References: <83080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83080#issuecomment-610397465
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bandresen the OOM issues pop up differently, we can see that every time @GrahamcOfBorg tries to build graalvm8. It's likely a gcc/clang compilation error happening in the process below, just need to see the logs and it should be easy to debug, but as you mention, it really is an hour process.
