From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: 0.12.9 -> 0.12.10
Date: Fri, 01 Jan 2016 12:30:29 +0000
Message-ID: <12013.c168304111@nixpkgs.nixlore.dev>
In-Reply-To: <12013@nixpkgs.nixlore.dev>
References: <12013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12013#issuecomment-168304111
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I can get the checks to pass within this PR. There seems to be something generally fishy with go packages at the moment. I fixed the one thing that I also likely broke a while ago. But the "pond" error is beyond my understanding right now and it's been broken for a while.
