From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:22:57 +0000
Message-ID: <18590.rc82694150@nixpkgs.nixlore.dev>
In-Reply-To: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82694150
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huginn/Gemfile b/pkgs/applications/misc/huginn/Gemfile
> @@ -0,0 +1,169 @@
> +Encoding.default_external = Encoding::UTF_8

This file could be probably replaced by

```
source "https://rubygems.org"

gem 'huginn', git: "https://github.com/cantino/huginn.git", ref: '005be58d30181b1e0ca5b29cc9a8729ee0d7bcab'
```
