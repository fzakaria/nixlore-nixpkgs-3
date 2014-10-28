From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] New package: frescobaldi
Date: Tue, 28 Oct 2014 09:59:04 +0000
Message-ID: <4653.c60732183@nixpkgs.nixlore.dev>
In-Reply-To: <4653@nixpkgs.nixlore.dev>
References: <4653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4653#issuecomment-60732183
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sepi travis tells it doesn't build on pypy2.4, can you add also isPyPy to disabled? `disabled = isPy3k || isPyPy;`
