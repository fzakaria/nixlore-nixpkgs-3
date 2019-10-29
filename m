From: "jkarni" <jkarni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject: fails downloading resolver
Date: Tue, 29 Oct 2019 13:27:43 +0000
Message-ID: <32005.c547418865@nixpkgs.nixlore.dev>
In-Reply-To: <32005@nixpkgs.nixlore.dev>
References: <32005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32005#issuecomment-547418865
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a good approach be to have `buildStackProject` take a hash for the stackage snapshot (like `fetchgit` etc), in which case we can allow ourselves impure downloads?
