From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Tue, 05 May 2020 22:06:35 +0000
Message-ID: <66311.c624331968@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-624331968
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Adding the `setupHook` to `bazel_0_29` resulted in successful build of `tensorflow_2`. Thanks! How come that PR didn't help?
