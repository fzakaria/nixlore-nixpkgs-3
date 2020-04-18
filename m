From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: home parameter breaks nextcloud
Date: Sat, 18 Apr 2020 19:32:21 +0000
Message-ID: <81623.c615932584@nixpkgs.nixlore.dev>
In-Reply-To: <81623@nixpkgs.nixlore.dev>
References: <81623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81623#issuecomment-615932584
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, how about writing an assertion that checks if `dataDir` starts with `/home`? But I'd be fine with adding documentation about this as well :)
