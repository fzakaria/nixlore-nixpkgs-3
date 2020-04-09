From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.1.0 -> 4.1.1
Date: Thu, 09 Apr 2020 16:54:55 +0000
Message-ID: <84823.rc406342653@nixpkgs.nixlore.dev>
In-Reply-To: <84823.rc406332471@nixpkgs.nixlore.dev>
References: <84823@nixpkgs.nixlore.dev> <84823.rc406332471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84823#discussion_r406342653
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
> @@ -124,6 +152,8 @@
>    };
>    capybara = {
>      dependencies = ["addressable" "mini_mime" "nokogiri" "rack" "rack-test" "regexp_parser" "xpath"];
> +    groups = ["test"];

You should be able to add `test` to the groups in the `default.nix`
