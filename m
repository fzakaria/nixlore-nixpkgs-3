From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile-gnome: fix build by building gwrap with guile-2.0
Date: Fri, 29 Sep 2017 05:24:01 +0000
Message-ID: <29836.c333033918@nixpkgs.nixlore.dev>
In-Reply-To: <29836@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836#issuecomment-333033918
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @globin and thanks for reviewing @orivej! I think for guile-xcb, it just hasn't been updated to work with guile 2.2, so I made a PR for fixing that: #29916. But I'm not 100% sure because this line mentions 2.2: https://github.com/mwitmer/guile-xcb/blob/db7d5a393cc37a56f66541b3f33938b40c6f35b3/configure.ac#L12
