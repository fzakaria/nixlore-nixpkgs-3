From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Mon, 28 Feb 2022 23:26:52 +0000
Message-ID: <85247.rc816330007@nixpkgs.nixlore.dev>
In-Reply-To: <85247.patch.0d774b6dcb28@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev> <85247.patch.0d774b6dcb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#discussion_r816330007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/reviewing-contributions.chapter.md b/doc/contributing/reviewing-contributions.chapter.md
> @@ -185,6 +185,111 @@ Sample template for a new module review is provided below.
> [...]
> +
> +    First, make sure that the listed GitHub handle matches the author of
> +    the commit.
> +
> +    Then, visit the URL `https://api.github.com/users/ghost` and
> +    validate that the `id` field matches the provided `githubId`.
> +
> +## Maintainer Teams

```suggestion
## Maintainer Teams {#reviewing-contributions-maintainer-teams}
```
