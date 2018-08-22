From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @vue/cli: init at 3.0.1
Date: Wed, 22 Aug 2018 11:23:36 +0000
Message-ID: <45456.rc211918399@nixpkgs.nixlore.dev>
In-Reply-To: <45456.rc211917725@nixpkgs.nixlore.dev>
References: <45456@nixpkgs.nixlore.dev> <45456.rc211917725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45456#discussion_r211918399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
> @@ -14,6 +14,7 @@
>  , "sloc"
>  , "vue-cli"
>  , "swagger"
> +, "@vue/cli"

If v6 is end-of-life it should be also removed all together.
