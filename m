From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages updates scipy and scikitlearn
Date: Fri, 07 Aug 2015 15:27:32 +0000
Message-ID: <9146.c128734222@nixpkgs.nixlore.dev>
In-Reply-To: <9146@nixpkgs.nixlore.dev>
References: <9146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9146#issuecomment-128734222
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build failed due to running out of memory

Which isn't untypical for scipy

## 

Also tested with Python 2.7, as well as pypy which cannot build since numpy cannot build, as expected.
