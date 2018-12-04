From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gdb: switch to python3
Date: Tue, 04 Dec 2018 23:27:40 +0000
Message-ID: <51315.c444299161@nixpkgs.nixlore.dev>
In-Reply-To: <51315@nixpkgs.nixlore.dev>
References: <51315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51315#issuecomment-444299161
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised to discover that the scripts that I use are already compatible with python3: this used to be a problem in the past. I would have added python2 variants of the affected packages if this were not the case, because python2 seems more suitable for scripting gdb with its string literals being byte strings.
