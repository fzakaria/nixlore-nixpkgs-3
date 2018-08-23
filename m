From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @vue/cli: init at 3.0.1
Date: Thu, 23 Aug 2018 20:37:11 +0000
Message-ID: <45456.rc212448926@nixpkgs.nixlore.dev>
In-Reply-To: <45456.rc211917725@nixpkgs.nixlore.dev>
References: <45456@nixpkgs.nixlore.dev> <45456.rc211917725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45456#discussion_r212448926
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
> @@ -14,6 +14,7 @@
>  , "sloc"
>  , "vue-cli"
>  , "swagger"
> +, "@vue/cli"

Yeah I agree on that. Maybe move everything listed in node-packages-v6.json to node-packages-v10.json so we don't lose anything. My understanding is that node versions are close enough to not be a huge issue for most use cases.
