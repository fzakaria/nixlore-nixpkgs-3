From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update python package enum34 1.0 -> 1.0.4
Date: Fri, 27 Mar 2015 14:06:47 +0000
Message-ID: <7028.c86950110@nixpkgs.nixlore.dev>
In-Reply-To: <7028@nixpkgs.nixlore.dev>
References: <7028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7028#issuecomment-86950110
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm [the build failed](https://travis-ci.org/NixOS/nixpkgs/builds/56096295) but it was due to:
`fatal: unable to access 'https://github.com/NixOS/nixpkgs.git/': Failed connect to github.com:443; Connection timed out`

Any way to trigger a rerun without rebasing?
