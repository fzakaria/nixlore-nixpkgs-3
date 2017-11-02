From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Thu, 02 Nov 2017 05:53:32 +0000
Message-ID: <19311.c341324727@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-341324727
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure is it a desired direction after @edolstra [comment](https://github.com/NixOS/nixpkgs/pull/27327#issuecomment-314797154):
> fetchFromGitHub should not have been introduced in the first place since it doesn't really provide any value over calling fetchzip directly
> ...
> So I no longer feel we should promote the use of fetchFromGitHub.
