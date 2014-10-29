From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Prevent issues like #4266
Date: Wed, 29 Oct 2014 00:58:01 +0000
Message-ID: <4709.c60858155@nixpkgs.nixlore.dev>
In-Reply-To: <4709@nixpkgs.nixlore.dev>
References: <4709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4709#issuecomment-60858155
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed but I'm not sure this commit is at fault : https://travis-ci.org/NixOS/nixpkgs/builds/39323130#L67

I'm in support, mass rebuilds aren't fun, but this is a nasty bug being fixed. Still need to do some testing locally.
