From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix support for qtbase-setup-hook
Date: Wed, 09 Aug 2017 15:23:15 +0000
Message-ID: <28065.r55274257@nixpkgs.nixlore.dev>
In-Reply-To: <28065@nixpkgs.nixlore.dev>
References: <28065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28065#pullrequestreview-55274257
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, but I wouldn't mind doing the simple thing and just "add[ing] all discovered directories to rpath" either. I guess its a tension between simplicity and backwards compat?

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
