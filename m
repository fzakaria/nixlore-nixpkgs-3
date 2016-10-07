From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/stripHash: print to stdout, not to variable
Date: Fri, 07 Oct 2016 13:22:41 +0000
Message-ID: <19324.rc82387287@nixpkgs.nixlore.dev>
In-Reply-To: <19324.patch.22cefd22702e@nixpkgs.nixlore.dev>
References: <19324@nixpkgs.nixlore.dev> <19324.patch.22cefd22702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19324#discussion_r82387287
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv.xml b/doc/stdenv.xml
> @@ -1235,17 +1235,16 @@ echo @foo@
>      <literal>strippedName</literal>. For example:

This still suggests that the result is stored in an env var
