From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.7 -> 2.7.1
Date: Thu, 20 Feb 2020 22:32:58 +0000
Message-ID: <80672.c589385213@nixpkgs.nixlore.dev>
In-Reply-To: <80672@nixpkgs.nixlore.dev>
References: <80672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80672#issuecomment-589385213
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless upstream provides security fixes for the older version we should try to avoid maintaining custom patch sets. Those will likely be incomplete since we lack the complete picture. I think that has also been done in the past unless there was some real breakage that wouldn't be acceptable.

In the past weechat upgrades weren't that intrusive but only the changelog / git log can tell that.
