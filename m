From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iops: init at 0.1
Date: Mon, 21 Sep 2015 07:56:55 +0000
Message-ID: <9967.c141902214@nixpkgs.nixlore.dev>
In-Reply-To: <9967@nixpkgs.nixlore.dev>
References: <9967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9967#issuecomment-141902214
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lol nice, I've written a very similar tool in C. I wonder when it does make sense to flush the cache when reading from raw devices. Perhaps to avoid something like bcache?
