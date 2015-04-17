From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoip: Install geolite database by default
Date: Fri, 17 Apr 2015 01:41:59 +0000
Message-ID: <7401.c93875887@nixpkgs.nixlore.dev>
In-Reply-To: <7401@nixpkgs.nixlore.dev>
References: <7401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7401#issuecomment-93875887
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx you're right, the more frequent rebuilds are a problem.
I've added a separate package geoip-full (with a configurable, but default database), so that nothing changes for dependents on the library.
