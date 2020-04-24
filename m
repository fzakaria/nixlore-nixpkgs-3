From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Fri, 24 Apr 2020 18:35:20 +0000
Message-ID: <80671.c619178211@nixpkgs.nixlore.dev>
In-Reply-To: <80671@nixpkgs.nixlore.dev>
References: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671#issuecomment-619178211
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well done for this fix - if I'd been using `master` I might not have lost half the afternoon to this issue, following the request though nginx in `gdb` ("_how_ can `ngx_http_set_etag` be making a call to `realpath`?").

~I'll look at doing the stable backport(s).~ Facepalm. You've already done the backports but I was working from a stale nixpkgs tree.
