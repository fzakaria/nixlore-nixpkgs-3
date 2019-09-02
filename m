From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 02 Sep 2019 14:34:11 +0000
Message-ID: <60219.c527169234@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527169234
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shados to address your first two points: if you use `systemd.tmpfiles.rules` to create the symlink and those problems disappear. I see your third point as something worth serious consideration, but on a service by service basis.

I'm not against having an option for specifying the state directory when there is a justification for such an option (like an application that can't deal with symlinks as you mentioned), but it would be nice if there **was** justification, as opposed to preference. But then again... this is just **my** opinion, and I don't make the rules.
