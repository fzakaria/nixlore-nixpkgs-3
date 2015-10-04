From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Sun, 04 Oct 2015 12:06:39 +0000
Message-ID: <10204.c145340014@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145340014
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, let's implement it via an additional option to `buildFHSUserEnv` (`profile` is sourced when we are already inside chroot). I'll take a look later!
