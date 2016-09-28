From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_accept_header: init at 0.3.2
Date: Wed, 28 Sep 2016 08:47:05 +0000
Message-ID: <18960.c250108376@nixpkgs.nixlore.dev>
In-Reply-To: <18960@nixpkgs.nixlore.dev>
References: <18960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18960#issuecomment-250108376
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late reply (quite busy those time)

Actually, the check phase do not find tests to run, but py.test it required as an install requirement… That is not the optimal solution since I should make sure that the tests are actually ran.

I’ll look into that, ASAP.
