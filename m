From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: browserpass not working ("Error: Specified native messaging host not found.")
Date: Thu, 15 Nov 2018 20:04:48 +0000
Message-ID: <50425.c439172370@nixpkgs.nixlore.dev>
In-Reply-To: <50425@nixpkgs.nixlore.dev>
References: <50425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50425#issuecomment-439172370
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry misread and assumed it was the same issue that've popped up a bunch of time with firefox. Chrome should indeed look for the manifest files under `/etc` so that's quite strange.
