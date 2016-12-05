From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add xpra display-manager
Date: Mon, 05 Dec 2016 14:03:41 +0000
Message-ID: <20904.c264861549@nixpkgs.nixlore.dev>
In-Reply-To: <20904@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904#issuecomment-264861549
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Have you tested that this does not break simple ```xpra shadow ssh:myserver```? I have to ask, because you are removing XPRA_LOG_DIR which I explicitly added in 6d48539fdb25b0bf2772352614707a9f23628e7e to make xpra run.

Btw, what does the xpra module give beyond ```xpra shadow ...```?
