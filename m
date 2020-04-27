From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: try to simplify call-for-review
Date: Mon, 27 Apr 2020 16:24:41 +0000
Message-ID: <86110.rc415959792@nixpkgs.nixlore.dev>
In-Reply-To: <86110.patch.93862d05f7dc@nixpkgs.nixlore.dev>
References: <86110@nixpkgs.nixlore.dev> <86110.patch.93862d05f7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86110#discussion_r415959792
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,4 +1,13 @@
> -
> +<!--
> +We would appreciate your reviews of other PRs to help with the large amounts of
> +pull request, especially simple package updates.

```suggestion
We would appreciate your review of other Pull Requests, especially simple package updates,
to help distribute the burden.
```

Or something similar? It sounds weird to me to say "your reviews of other PRs to help with pull requests" -- either stick with the acronym, or don't (and the structure was just plain weird IMHO).

---

Also, related to the general structure: maybe it would be better to reflow this to fit 72-80 characters? I think it would look nicer, but if the current layout works fine for the `hub` use-case, feel free to disregard this.
