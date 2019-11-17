From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechatScripts.weechat-matrix: init at unstable-2019-11-10
Date: Sun, 17 Nov 2019 06:50:28 +0000
Message-ID: <73460.rc347120402@nixpkgs.nixlore.dev>
In-Reply-To: <73460.rc347071435@nixpkgs.nixlore.dev>
References: <73460@nixpkgs.nixlore.dev> <73460.rc347071435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73460#discussion_r347120402
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "weechat-matrix";
> +    rev = "69ad2a9c03d516c212d3d0700dbb2bfe654f6365";
> +    sha256 = "1mfbkag5np2lgv6f31nyfnvavyh67jrrx6gxhzb8m99dd43lgs8c";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pyopenssl
> +    typing

I'm also okay with this
