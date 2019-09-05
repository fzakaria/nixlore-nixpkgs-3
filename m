From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: improve content
Date: Thu, 05 Sep 2019 12:58:03 +0000
Message-ID: <67962.rc321242317@nixpkgs.nixlore.dev>
In-Reply-To: <67962.rc320571383@nixpkgs.nixlore.dev>
References: <67962@nixpkgs.nixlore.dev> <67962.rc320571383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67962#discussion_r321242317
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,48 +1,114 @@
> [...]
> +maintainer(s). The *Nixpkgs committers* are people who have been given
> +permission to merge.
> +
> +Most contributions are based on and merged into these branches:
> +
> +* `master` is the main branch where all small contributions go
> +* `staging` is branched from master, and mass-rebuilds (changes
> +  affecting over 100 packages) and other large contributions go to this

It would be nice to better define this somewhere. Maybe I need to take this out and make an RFC. As a data point, I settled on making r-ryantm PR to staging if it results in 100 or more package rebuilds.
