From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethrun: init at 0.1.0
Date: Sat, 22 Apr 2017 09:12:04 +0000
Message-ID: <24819.c296359814@nixpkgs.nixlore.dev>
In-Reply-To: <24819@nixpkgs.nixlore.dev>
References: <24819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24819#issuecomment-296359814
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, interesting!

In my own investigations, I actually got this same error as on Hydra but only sometimes -- rerunning the exact same build (`<up> <enter>` in bash) would yield the `basename: no operand` error very roughly 50% of the time.

I didn't investigate further because I'm quite ignorant of exactly how Cargo works, and this seemed very mysterious.
