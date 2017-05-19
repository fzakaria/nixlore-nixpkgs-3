From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Fri, 19 May 2017 22:39:38 +0000
Message-ID: <25931.c302826877@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-302826877
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I tought to make it more consistent within NixOS than with upstream. However it might be worth to discuss if it makes sense to move these to what upstream does as we change it.

See #25753 for a similar change regarding PostgreSQL.
