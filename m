From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow setting timezone via timedatectl
Date: Sat, 08 Jul 2017 09:13:44 +0000
Message-ID: <26469.c313844714@nixpkgs.nixlore.dev>
In-Reply-To: <26469@nixpkgs.nixlore.dev>
References: <26469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26469#issuecomment-313844714
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And this isn't ignoring the fixed-timezone use case for servers at all — it preserves the previous behaviour unless they don't have a timezone set, in which case the only change it makes is allowing imperative timezone changes.
