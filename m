From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 1.6.0 -> 1.6.2
Date: Thu, 20 Oct 2016 11:30:27 +0000
Message-ID: <19705.c255080591@nixpkgs.nixlore.dev>
In-Reply-To: <19705@nixpkgs.nixlore.dev>
References: <19705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19705#issuecomment-255080591
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mesos package was set broken a couple of weeks ago (#19040) as version 0.28.2 has a security issue. There are some efforts to package mesos version 1.0.1 (#19064), but it's not fully done yet.
The spark package doesn't build with mesos being broken, even if the dependency is just optional.
