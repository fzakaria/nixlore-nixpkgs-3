From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (backport) asciidoctor: 1.5.7.1 -> 2.0.10
Date: Mon, 17 Jun 2019 14:18:54 +0000
Message-ID: <63327.rc294321007@nixpkgs.nixlore.dev>
In-Reply-To: <63327.patch.fc7442d56891@nixpkgs.nixlore.dev>
References: <63327@nixpkgs.nixlore.dev> <63327.patch.fc7442d56891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63327#discussion_r294321007
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
> @@ -1,9 +1,7 @@
>  source 'https://rubygems.org'
>  gem 'asciidoctor'
>  gem 'asciidoctor-diagram'
> -gem 'asciidoctor-bespoke'

We generally don't like to remove functionality from release branches. Is there a way to bring this back?
