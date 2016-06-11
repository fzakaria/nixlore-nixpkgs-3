From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `gd` build on Darwin
Date: Sat, 11 Jun 2016 09:42:17 +0000
Message-ID: <16119.c225348018@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119#issuecomment-225348018
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Always using autoconf would introduce new dependencies on Linux build, so I thought it'd be better to just add Darwin as an example. I'll modify as you described, thanks.
