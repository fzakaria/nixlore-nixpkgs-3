From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce `foreach`, `combined` and `combined map` idioms
Date: Sat, 09 Mar 2019 13:24:21 +0000
Message-ID: <57091.c471176682@nixpkgs.nixlore.dev>
In-Reply-To: <57091@nixpkgs.nixlore.dev>
References: <57091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57091#issuecomment-471176682
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay with the `foreach` function, its two forms can be explained as "Takes an iteratable data structure and a function that gets executed for each element". But `combined` feels just like a mess, I have no idea what those 4 forms are supposed to be and I think it would be more confusing than anything.
