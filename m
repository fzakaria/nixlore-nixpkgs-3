From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Improve printing experience and update related packages
Date: Sat, 15 Nov 2014 13:48:51 +0000
Message-ID: <4857.c63172914@nixpkgs.nixlore.dev>
In-Reply-To: <4857@nixpkgs.nixlore.dev>
References: <4857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4857#issuecomment-63172914
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked through my Hydra and it looks like new cups breaks libgnomecups and some related library in KDE -- I don't have time to fix that right now, so let's revert. Also we need to pull https://github.com/abbradar/nixpkgs/commit/1f78ef949508454b339bac13795a9c766d18c561 -- I hope we don't deal with changing files here and I've just used bad hashes.
