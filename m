From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: restrict platform to linux
Date: Mon, 12 Mar 2018 00:02:37 +0000
Message-ID: <36788.c372161699@nixpkgs.nixlore.dev>
In-Reply-To: <36788@nixpkgs.nixlore.dev>
References: <36788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36788#issuecomment-372161699
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some underlying dependencies failing. `qtkeychain` was one (fix in #36834), but there are others.
I'll update the message to reflect this.
