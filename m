From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache: Replace port option by listen option
Date: Wed, 28 Jan 2015 09:59:25 +0000
Message-ID: <5964.c71808398@nixpkgs.nixlore.dev>
In-Reply-To: <5964@nixpkgs.nixlore.dev>
References: <5964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5964#issuecomment-71808398
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from lethalman's message of Wed Jan 28 09:32:43 +0000 2015:
https://github.com/NixOS/nixpkgs/pull/5542/commits
=> "nixos-module-resource-tracking"

I hate servers not doing what they should. If you by accident configure
two servers to use the same ports you eventually might want to know.

If that is something I want to do in the future I would have to start
parsing the string. I don't know which is better.
