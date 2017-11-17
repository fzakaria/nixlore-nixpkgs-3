From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeWrapper: add --set-default
Date: Fri, 17 Nov 2017 12:32:33 +0000
Message-ID: <31767.c345232191@nixpkgs.nixlore.dev>
In-Reply-To: <31767@nixpkgs.nixlore.dev>
References: <31767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31767#issuecomment-345232191
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this ready for staging: `--set-default` and `--set-eval` behave as expected, they did not require any changes since I've submitted the PR. The packages touched by the second and third commits are properly wrapped. If something is missing, it will not cause a mass rebuild.
