From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: reword meta prose
Date: Thu, 22 Oct 2026 20:31:02 +0000
Message-ID: <576829.rc4353208486@nixpkgs.nixlore.dev>
In-Reply-To: <576829@nixpkgs.nixlore.dev>
References: <576829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576829#discussion_r4353208486
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022203102.fKjjWkjBUoq3oTa8RedQD-C5XZpifkm2O1OYzX_fJUY@z>

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -440,4 +439,4 @@
>  
>  ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
>  
> -- Create the first release note entry in this section!
> +- Create the first release note entry.

Maybe not leave this in the rendered text?
```suggestion
<!-- Create the first release note entry. -->
```
And/or provide an explanation:
```suggestion
Additions and improvements are yet to be logged.
```
