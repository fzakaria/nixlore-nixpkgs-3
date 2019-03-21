From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Thu, 21 Mar 2019 15:59:01 +0000
Message-ID: <56411.c475290940@nixpkgs.nixlore.dev>
In-Reply-To: <56411@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#issuecomment-475290940
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the documentation according to the given advice.

I also ended up removing `os` and `arch` from the docs. The options still exist in the module as I think it's important to expose them as they're part of the spec, but more work needs to be put into making them useful before they should be mentioned in the manual.
