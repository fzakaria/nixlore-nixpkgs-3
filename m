From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skypeforlinux: 8.11.0.4 -> 8.11.76.8
Date: Tue, 12 Dec 2017 23:48:19 +0000
Message-ID: <32604.c351233426@nixpkgs.nixlore.dev>
In-Reply-To: <32604@nixpkgs.nixlore.dev>
References: <32604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32604#issuecomment-351233426
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 8.11.0.4 to 8.11.76.8 bump was mainly because I happened to notice that the new version was available. I don't know if this bump actually adds any major benefit. I did try running the new version, though, and everything seems to work OK.

The 5.5.0.1 in stable needs to be bumped to a later version because the Skype people changed the 5.5.0.1 deb archive in-place to a version that just prints something along the lines of "you are running an old version of skype, please upgrade" ☹️
