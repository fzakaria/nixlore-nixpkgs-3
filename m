From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 21 Mar 2023 08:51:38 +0000
Message-ID: <3702.c1477463422@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1477463422
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @michalrus subsequently stopped using his module and deleted it. I updated it slightly to work with recent NixOS: https://gist.github.com/graham33/fdbdcc18317a621d9dd54beb36be6683

I agree with @busti that this seems like it's good enough to just add as a regular user option. Happy to make a PR if that helps?
