From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rapid-photo-downloader / rawkit: fails to build
Date: Mon, 04 Mar 2019 15:53:45 +0000
Message-ID: <56815.c469303981@nixpkgs.nixlore.dev>
In-Reply-To: <56815@nixpkgs.nixlore.dev>
References: <56815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56815#issuecomment-469303981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _However_ on launch Rapid Photo Downloader complains:
> 
> ```
> ERROR    pymediainfo is installed, but the library libmediainfo appears to be missing
> ```
> ...still working on figuring out that one.

That might be due to https://github.com/NixOS/nixpkgs/commit/4c0f0a014b067e47d4d940aee470fb9397ee8d13#r32576935.
