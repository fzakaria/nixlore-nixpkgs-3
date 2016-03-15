From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Tue, 15 Mar 2016 09:04:54 +0000
Message-ID: <13843.c196729997@nixpkgs.nixlore.dev>
In-Reply-To: <13843@nixpkgs.nixlore.dev>
References: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843#issuecomment-196729997
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I suspect this is not a regression from 4.7.1 but caused either by chance or due to upgraded environment, posibly CMake. I've asked on #kdevelop@freenode and they haven't seen the issue before, but pointed to CMake as a possible culprit.

Anyway it's not economical for me to do any further testing of this locally. I recommend removing enableParallelBuilding and seeing if that works around the issue.
