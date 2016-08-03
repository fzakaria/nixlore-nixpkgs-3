From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update upstream versions
Date: Wed, 03 Aug 2016 16:19:09 +0000
Message-ID: <17482.c237287208@nixpkgs.nixlore.dev>
In-Reply-To: <17482@nixpkgs.nixlore.dev>
References: <17482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17482#issuecomment-237287208
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Are you sure it isn't covered by this one? Looks like `google-chrome` [depends on `chromium.upstream-info`](https://github.com/NixOS/nixpkgs/blob/ef46388c487cc58cd064ba2298a4ea9c7076c28a/pkgs/applications/networking/browsers/google-chrome/default.nix#L35), which I updated here.
