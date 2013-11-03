From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: update to version 2.6.3
Date: Sun, 03 Nov 2013 15:18:44 +0000
Message-ID: <1155.c27646412@nixpkgs.nixlore.dev>
In-Reply-To: <1155@nixpkgs.nixlore.dev>
References: <1155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1155#issuecomment-27646412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also do `nix-env -f . -qa '*' --meta --xml --drv-path --show-trace` before pushing. That command will tell you if maintainer or license attributes are misspelled (which nix-build does not catch).

Pushed to master. Thanks!
