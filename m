From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.gevent broken since upgrading to Python 2.7.9
Date: Tue, 10 Mar 2015 21:58:45 +0000
Message-ID: <5782.c78157697@nixpkgs.nixlore.dev>
In-Reply-To: <5782@nixpkgs.nixlore.dev>
References: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782#issuecomment-78157697
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles it's coming from gunicorn, but it's using gevent workers and hitting the same codepath. I'll figure something out :)
