From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: add `pipe` function
Date: Fri, 18 Oct 2019 16:42:04 +0000
Message-ID: <71348.r304008848@nixpkgs.nixlore.dev>
In-Reply-To: <71348@nixpkgs.nixlore.dev>
References: <71348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71348#pullrequestreview-304008848
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM, although personally I'd like a `compose = flip pipe` function.

I can understand the argument that it is confusing which order the functions will be applied, but there are a few places in our code-base at work I would like to use the `compose` function in a point-free manner.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
