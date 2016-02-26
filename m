From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.19.6 -> 0.19.7
Date: Fri, 26 Feb 2016 15:17:05 +0000
Message-ID: <13145.c189319078@nixpkgs.nixlore.dev>
In-Reply-To: <13145@nixpkgs.nixlore.dev>
References: <13145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13145#issuecomment-189319078
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround with less rebuilding needed I've reverted patch c38eb526d59e2fcc985a0459e94a6ad30b1d3706 locally (changing it a bit to make sure when actual fixes hit master `rebase` will yell at me to skip it).
