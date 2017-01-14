From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sat, 14 Jan 2017 16:51:00 +0000
Message-ID: <21875.c272636265@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-272636265
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've used `interface` in the code and `device` in the docs, I guess you forgot those after renaming, I definitely prefer `interface`, that would be the option I'd look for intuitively.

I'd like input from @nbp for the `coerce...` part, but otherwise lgtm!
