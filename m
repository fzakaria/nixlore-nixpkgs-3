From: "akirakyle" <akirakyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Tue, 24 Mar 2020 17:12:25 +0000
Message-ID: <83049.c603378906@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-603378906
X-GitHub-Login: akirakyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned, I managed to get the latest firefox by pinning to the last building version on hydra, which is still the current firefox version. I'm not sure why the firefox build is failing now on hydra but as "just a user" on a release channel I shouldn't have to really care since the channel should wait to update until hydra successfully builds critical packages such as firefox. At least this is the way it works on x86_64 but on aarch64 there seems to be no equivalent of a stable nixos-19.09 channel that will wait to update until such critical packages are successfully built.
