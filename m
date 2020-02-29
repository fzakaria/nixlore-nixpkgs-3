From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 29 Feb 2020 16:51:48 +0000
Message-ID: <68115.c592965199@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-592965199
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I am aware that the tests fail, my PR is adding a dependency which is necessary for the tests to run. I am suspecting that the package is broken but this was previously undetected since the tests were being skipped, due to the lack of `cairo`. Unfortunately I don't know how to fix it.
