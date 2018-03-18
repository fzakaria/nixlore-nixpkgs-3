From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [17.09] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 20:54:12 +0000
Message-ID: <37313.c374046026@nixpkgs.nixlore.dev>
In-Reply-To: <37313@nixpkgs.nixlore.dev>
References: <37313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37313#issuecomment-374046026
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did bump the rust version beyond the actual requirement as per [Rust Update Policy for Firefox](https://wiki.mozilla.org/Rust_Update_Policy_for_Firefox) we will need 1.24.0 next month if we intend to keep firefox updated for another round on 17.09. Who knows what kind of (security) issues might show up..
