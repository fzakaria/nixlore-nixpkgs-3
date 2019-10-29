From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: only build docs on linux
Date: Tue, 29 Oct 2019 21:39:15 +0000
Message-ID: <72269.c547641528@nixpkgs.nixlore.dev>
In-Reply-To: <72269@nixpkgs.nixlore.dev>
References: <72269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72269#issuecomment-547641528
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current attribute gtk3 on the 19.09 channel does not generate the devdoc output (so I can't compare wrt this).

I was able to build this on linux, it generates the devdoc output with files with exactly the same hashes as HEAD^
