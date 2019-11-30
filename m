From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss should be less verbose by default
Date: Sat, 30 Nov 2019 12:38:00 +0000
Message-ID: <74427.c559961387@nixpkgs.nixlore.dev>
In-Reply-To: <74427@nixpkgs.nixlore.dev>
References: <74427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74427#issuecomment-559961387
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really doesn't seem like the `bug` label is appropriate here. This is a (arguably poor) design decision by upstream, not a bug and definitely not a nixos bug.

I'm not sure it is the job of nixos to be "fixing" annoyances like this. Given the fix is so minimal I might suggest a wiki entry on how to adjust your `configuration.nix` and users which find this service overly verbose are free to apply to their own system.

My opinion, at least :man_shrugging:
