From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitiles: init
Date: Mon, 16 Dec 2019 16:17:57 +0000
Message-ID: <74862.c566131240@nixpkgs.nixlore.dev>
In-Reply-To: <74862@nixpkgs.nixlore.dev>
References: <74862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74862#issuecomment-566131240
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I am just an annoying literalist: `fetchFromGitiles` says it accepts
>> arguments similar to `fetchgit`, and the latter says it prefers full
>> `refs/tags/` form so I wonder whether Gitiles fully supports the full
>> form.
>
>It does support it, but I still don't want to use it here, because

Ah that's fine, I agree about scope, I was just checking that the level
of consistency doesn't go down when inheriting the full-reference 
support promise (not all web frontends like slash-separated arguments).
