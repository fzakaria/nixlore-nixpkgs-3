From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap : 4.4.12 -> 4.8.3
Date: Fri, 03 Jun 2016 14:34:52 +0000
Message-ID: <15939.c223595796@nixpkgs.nixlore.dev>
In-Reply-To: <15939@nixpkgs.nixlore.dev>
References: <15939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15939#issuecomment-223595796
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this script needs bash (full of bashisms). In that case could I just require bash, and do `bash ../bin/BuildPackages.sh` (which ignores the broken `#` line anyway)
