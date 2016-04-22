From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent Remove python dependency
Date: Fri, 22 Apr 2016 19:45:15 +0000
Message-ID: <8257.c213565693@nixpkgs.nixlore.dev>
In-Reply-To: <8257@nixpkgs.nixlore.dev>
References: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257#issuecomment-213565693
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python indeed seems to be hardly used so this solution is good I think. But don't add a second version that has Python. If someone needs that, they can just override.
