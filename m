From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Un-remove some test data
Date: Mon, 07 Jan 2019 03:38:39 +0000
Message-ID: <53479.c451812931@nixpkgs.nixlore.dev>
In-Reply-To: <53479@nixpkgs.nixlore.dev>
References: <53479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53479#issuecomment-451812931
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh - Sorry, do you mind clarifying your proposed solution here? My understanding is that the standard library has a module called `asyncio.test_utils`, which relies on the `.pem` file existing. Code that uses the Python standard library will thus break if we don't include these files. This feels like we're doing the wrong thing here, not a problem with Python.
