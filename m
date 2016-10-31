From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Mon, 31 Oct 2016 19:32:47 +0000
Message-ID: <19940.c257396169@nixpkgs.nixlore.dev>
In-Reply-To: <19940@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#issuecomment-257396169
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp ...Can I rename the pull request then?

Also more seriously travis correct found a real bug. The package in all-packages that now uses `mkPackages` is broken.
