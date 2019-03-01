From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Fri, 01 Mar 2019 05:50:52 +0000
Message-ID: <56401.c468551287@nixpkgs.nixlore.dev>
In-Reply-To: <56401@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#issuecomment-468551287
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash is wrong, probably wasn't updated when moving from 1.1 to the latest git.  Or however it happened, it seems wrong now--`nix-prefetch-url -A hackertyper.src` from your nixpkgs source tree will produce the correct hash.
