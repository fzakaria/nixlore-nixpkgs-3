From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us segfaults at startup
Date: Fri, 03 May 2019 18:25:45 +0000
Message-ID: <60784.c489194088@nixpkgs.nixlore.dev>
In-Reply-To: <60784@nixpkgs.nixlore.dev>
References: <60784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60784#issuecomment-489194088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try `env QT_PLUGIN_PATH= zoom-us` to see if it is the same issue.
