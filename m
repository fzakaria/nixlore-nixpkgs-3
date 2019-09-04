From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: improve content
Date: Wed, 04 Sep 2019 04:13:22 +0000
Message-ID: <67962.rc320565607@nixpkgs.nixlore.dev>
In-Reply-To: <67962.rc320084835@nixpkgs.nixlore.dev>
References: <67962@nixpkgs.nixlore.dev> <67962.rc320084835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67962#discussion_r320565607
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,48 +1,115 @@
> [...]
> +# Contributing
> +
> +Nixpkgs is among the most active projects on GitHub. While thousands
> +of open issues and pull requests might seem a lot at first, it helps
> +consider it in the context of the scope of the project. Nixpkgs
> +describes how to build over 40,000 pieces of software and implements a
> +Linux distribution. The [GitHub Insights](https://github.com/NixOS/nixpkgs/pulse)
> +page gives a sense of the project activity. For example, in August

This was something I was also thinking about: it seems nice to have some numbers since they help in reference to the issue and pull request numbers on the page at the same time, but maybe not worth the maintenance hassle of updating it. I took it out.
