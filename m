From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Sun, 19 Nov 2017 17:07:31 +0000
Message-ID: <22729.c345532535@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-345532535
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My use case was to play around with the chromium source tree. The tools to do so (repo, gclient, hooks) are complicated, chromium-specific and prone to a high rate of change, thus good candidates to be worked within an FHS env.
`lsb_release` is one of the tools, that chromium expects to be functional
