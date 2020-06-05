From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lbry: init at 0.44.0
Date: Fri, 05 Jun 2020 20:22:37 +0000
Message-ID: <85769.c639781255@nixpkgs.nixlore.dev>
In-Reply-To: <85769@nixpkgs.nixlore.dev>
References: <85769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85769#issuecomment-639781255
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I converted this change to a default.nix and built it, but running `result/bin/lbry` gave this output

    Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
    Trace/breakpoint trap (core dumped)
