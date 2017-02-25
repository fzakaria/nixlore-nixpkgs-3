From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjsHEAD: unbreak
Date: Sat, 25 Feb 2017 12:55:08 +0000
Message-ID: <23133.c282482248@nixpkgs.nixlore.dev>
In-Reply-To: <23133@nixpkgs.nixlore.dev>
References: <23133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23133#issuecomment-282482248
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look. So it is only ghcjsHEAD that works. I will look into ghcjs, but that is a little more involved.
The reason for unbreaking at least one ghcjs is that I would like hydra to distribute a binary.
