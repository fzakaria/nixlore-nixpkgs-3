From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub unstable archive tracking issue
Date: Sat, 23 Dec 2017 02:53:28 +0000
Message-ID: <32997.c353702812@nixpkgs.nixlore.dev>
In-Reply-To: <32997@nixpkgs.nixlore.dev>
References: <32997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32997#issuecomment-353702812
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `#L` should have been a part of the link.

I'm going to fix this on the weekend.

I'm not entirely sure whether they should be replaced with `fetchFromGitHub` or `fetchzip`. The latter is slightly simpler to generate, results in a smaller diff, currently does not have any practical downsides, and may be converted to `fetchFromGitHub` later, but it contributes a lot of examples of not using `fetchFromGitHub` for GitHub.
