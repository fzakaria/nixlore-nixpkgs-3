From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firehol: init at 3.1.4, iprange: init at 1.0.3
Date: Fri, 08 Sep 2017 22:32:50 +0000
Message-ID: <29125.rc137902985@nixpkgs.nixlore.dev>
In-Reply-To: <29125.rc137853689@nixpkgs.nixlore.dev>
References: <29125@nixpkgs.nixlore.dev> <29125.rc137853689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29125#discussion_r137902985
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firehol/default.nix b/pkgs/applications/networking/firehol/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      +        #        ac_cv_ping_6_opt=yes
> +      +        #    fi
> +      +        #    cat conftest.out >&AS_MESSAGE_LOG_FD
> +      +        #    rm -f conftest.out
> +      +        #fi
> +           ])
> +
> +           AS_IF([test "x$ac_cv_ping_6_opt" = "xyes"],[

Could you point me to an example for this?
And is this even required? I think we can assume that the *newer* ping is available.
Thanks for your feedback!
