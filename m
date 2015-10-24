From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing zsh completions
Date: Sat, 24 Oct 2015 10:29:57 +0000
Message-ID: <10572.c150782071@nixpkgs.nixlore.dev>
In-Reply-To: <10572@nixpkgs.nixlore.dev>
References: <10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10572#issuecomment-150782071
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

man completion solved by adding `systemPackages = [ ... man_db]` and `environment.etc."man_db.conf".text = "MANDATORY_MANPATH /run/current-system/sw/share/man";
`
