From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 12:49:12 +0000
Message-ID: <47519.rc221427220@nixpkgs.nixlore.dev>
In-Reply-To: <47519@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r221427220
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/.gitignore b/pkgs/development/tools/vagrant/.gitignore
> @@ -0,0 +1,2 @@
> +/Gemfile
> +/Gemfile.lock

Why would these files end up here? (Just wondering why they need to be ignored)
