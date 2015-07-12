From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blaze: init at 0.8.2
Date: Sun, 12 Jul 2015 12:09:14 +0000
Message-ID: <8768.c120714727@nixpkgs.nixlore.dev>
In-Reply-To: <8768@nixpkgs.nixlore.dev>
References: <8768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8768#issuecomment-120714727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some optional dependencies as well that I did not include here yet. However, I think it is best if by default those are installed as well. It's not really clear how each optional dependency is used.
Add a flag `optional=true` in this case?
