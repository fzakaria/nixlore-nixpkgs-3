From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: weechat
Date: Mon, 13 Feb 2017 20:32:15 +0000
Message-ID: <22746.c279513208@nixpkgs.nixlore.dev>
In-Reply-To: <22746@nixpkgs.nixlore.dev>
References: <22746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22746#issuecomment-279513208
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing in particular, but the way weechat is structured lends itself very well to including/excluding the features without any recompilation, so they can be enabled/disabled without losing the ability to rely on a binary cache as I mentioned in the original post. I think it would be good to take advantage of this.
