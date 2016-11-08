From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Tue, 08 Nov 2016 04:02:01 +0000
Message-ID: <16540.c259039979@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-259039979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grp Okays thanks! I think I've got something figured out.

With the exception of pkill all of the commands are building. I still want @copumpkin to take a look at this though because I know that the NIX_CFLAGS_COMPILE isn't a very good way to solve the upstream issue.

For this to really work 100%, we'll want to use the xcodebuild install phase (facebook/xcbuild#62). For now I've just got some copy commands hard coded.
