From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vdirsyncer (+ one dep), khard
Date: Sun, 15 Oct 2017 04:19:41 +0000
Message-ID: <29107.c336685358@nixpkgs.nixlore.dev>
In-Reply-To: <29107@nixpkgs.nixlore.dev>
References: <29107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29107#issuecomment-336685358
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant changing the LC_ALL variable to the test part where it's used:
 https://github.com/teto/nixpkgs/commit/fcbbf45a6451ee27fa69deb857983a246179c510#diff-fa94f0db0527b004ae3809fa214083a0L26 . I am worried about side effects (though there may be none ?! like does the LC_ALL get exported in nix-shell ?)
