From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (backport) asciidoctor: 1.5.7.1 -> 2.0.10
Date: Thu, 20 Jun 2019 12:49:01 +0000
Message-ID: <63327.rc295788823@nixpkgs.nixlore.dev>
In-Reply-To: <63327.rc294321007@nixpkgs.nixlore.dev>
References: <63327@nixpkgs.nixlore.dev> <63327.rc294321007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63327#discussion_r295788823
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
> @@ -1,9 +1,7 @@
>  source 'https://rubygems.org'
>  gem 'asciidoctor'
>  gem 'asciidoctor-diagram'
> -gem 'asciidoctor-bespoke'

I created one commit on top, that brings back bespoke. @basvandijk PTAL.
