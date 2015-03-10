From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.gevent broken since upgrading to Python 2.7.9
Date: Tue, 10 Mar 2015 12:47:19 +0000
Message-ID: <5782.c78046116@nixpkgs.nixlore.dev>
In-Reply-To: <5782@nixpkgs.nixlore.dev>
References: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782#issuecomment-78046116
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `wal-e`, things seem to be working with a build against 0fd3db4ba1d1d6d3a6108970ef96b24853593414. @benley looks like your error is in gunicorn, so maybe that's something else.
