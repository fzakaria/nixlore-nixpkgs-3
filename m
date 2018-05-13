From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.4.0 -> 3.5.0
Date: Sun, 13 May 2018 16:36:51 +0000
Message-ID: <40439.c388639528@nixpkgs.nixlore.dev>
In-Reply-To: <40439@nixpkgs.nixlore.dev>
References: <40439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40439#issuecomment-388639528
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji yes, that API change can lead to broken plugins not compatible with 3.5.0, but this *should* not affect us, as the NixOS matomo module does not support installing additional plugins, neither from marketplace nor custom ones. Only the Core Plugins shipped with the release do work, and they are compatible.

“Should not affect us”, as in “does not affect us, unless someone found a clever way how it's possible to install plugins that they did not tell me about or upstream it, but it doesn't work out of the box and I'm quite sure it's not trivial”.

(:+1: for verifying my claims!)
