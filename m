From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bug_report.md: ask to notify maintainers
Date: Mon, 13 Apr 2020 21:59:54 +0000
Message-ID: <84967.rc407746138@nixpkgs.nixlore.dev>
In-Reply-To: <84967.patch.29efd1e6a465@nixpkgs.nixlore.dev>
References: <84967@nixpkgs.nixlore.dev> <84967.patch.29efd1e6a465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84967#discussion_r407746138
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/bug_report.md b/.github/ISSUE_TEMPLATE/bug_report.md
> @@ -25,6 +25,12 @@ If applicable, add screenshots to help explain your problem.
>  **Additional context**
>  Add any other context about the problem here.
> 
> +**Notify maintainers**
> +<!--
> +Please @ people who are in `meta.maintainers` of a package or module.
> +If in doubt, check git blame for whomever last touched something.

Wording suggestion:

```suggestion
Please @ people who are in the `meta.maintainers` list of the offending package or module.
If in doubt, check `git blame` for whoever last touched something.
```

"He/she/they touched it last!" not "Him/her/them touched it last!" (is how I remember the difference).
