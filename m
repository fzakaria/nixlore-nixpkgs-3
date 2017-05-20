From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Qt: purify plugin paths, unify Linux and Darwin builders
Date: Sat, 20 May 2017 14:19:38 +0000
Message-ID: <25285.c302876007@nixpkgs.nixlore.dev>
In-Reply-To: <25285@nixpkgs.nixlore.dev>
References: <25285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285#issuecomment-302876007
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes For the moment, we can set `QT_PLUGIN_PATH` from the NixOS module.

In the longer-term, I am working on some changes to our Qt packages for better integration with the user environment. That includes reverting 6169bd9 (or at least, bringing back something like what we had before). Sorry for the churn!
