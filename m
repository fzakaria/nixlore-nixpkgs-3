From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] pytest fails to build with "AttributeError: 'str' object has no attribute 'pattern'"
Date: Wed, 22 Apr 2020 18:01:51 +0000
Message-ID: <85386.c617938371@nixpkgs.nixlore.dev>
In-Reply-To: <85386@nixpkgs.nixlore.dev>
References: <85386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85386#issuecomment-617938371
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While Python 3.8 was included in 19.09, we did not recurse into the package set nor made any attempt at supporting the Python 3.8 package set. The far majority of Python 3.8 packages were not functioning with 19.09.
