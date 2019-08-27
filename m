From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Tue, 27 Aug 2019 16:26:16 +0000
Message-ID: <60386.r280317431@nixpkgs.nixlore.dev>
In-Reply-To: <60386@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#pullrequestreview-280317431
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the nitpick, it looks good to me.

Regarding the `index.html` location, I would put it in its own output knowing that it would break existing installations. If you feel that it would be too invasive, I would just leave it as-is in that case.
