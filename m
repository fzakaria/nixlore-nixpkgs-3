From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Sun, 06 Jan 2019 13:09:59 +0000
Message-ID: <35027.c451740493@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-451740493
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have problems building pyopencl that has pybind11 as a dependency: pybind11 is not found. Perhaps it's because it's not installed as a Python package at the moment? I opened an issue: https://github.com/NixOS/nixpkgs/issues/53497
