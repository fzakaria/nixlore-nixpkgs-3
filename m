From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Sun, 14 Oct 2018 05:50:29 +0000
Message-ID: <48207.r164485627@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#pullrequestreview-164485627
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! It would be nice if Nix could gracefully downgrade to non-sandboxed in this case though.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
