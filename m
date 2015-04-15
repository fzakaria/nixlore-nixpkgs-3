From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add AppArmor PAM support
Date: Wed, 15 Apr 2015 16:57:50 +0000
Message-ID: <7344.c93486514@nixpkgs.nixlore.dev>
In-Reply-To: <7344@nixpkgs.nixlore.dev>
References: <7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7344#issuecomment-93486514
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now thinking that it probably only ever makes sense to enable this for specific PAM services which deal with login/changing user/group. It doesn't matter currently, because of session optional, but please do not merge yet.
