From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Wed, 03 Jul 2019 12:26:09 +0000
Message-ID: <64195.c508071127@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-508071127
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never used the differential algebraic part of SUNDIALS. I think the only thing one can do is report it to the maintainers of scikits-odes. One of the problems I've had in the past is that if a matrix is selected at random and is close to being singular then tests will fail. Maybe it's something like that?
