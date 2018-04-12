From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Thu, 12 Apr 2018 16:27:35 +0000
Message-ID: <38624.c380865360@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-380865360
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is turning out to be more difficult than I thought. I think I will open a separate PR with the "good" commits from this (leaving out any actual codesigning) that help to get codesigning working. Most likely will  be: e51405db3e5d5e89e1a9dd8251ef00df0f771913...77ac9c50dce15b681d368b508d88b8b6c8440d15. Hopefully there are no objections to that! (the end result is just packaging security_systemkeychain which has codesign)
