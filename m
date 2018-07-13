From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Fri, 13 Jul 2018 12:13:51 +0000
Message-ID: <42832.c404815589@nixpkgs.nixlore.dev>
In-Reply-To: <42832@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#issuecomment-404815589
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m sorry, I have to revert this change for now, in consultation with @mboes . We can’t just dump hundreds of lines of external files into our package definitions, this will be unmaintainable in the long run.

I’m sure we can find a better way to fix the build for darwin.
