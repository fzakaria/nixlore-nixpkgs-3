From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A (rough but working) way to restart systemd to activate config changes.
Date: Thu, 25 Jun 2020 06:55:56 +0000
Message-ID: <35036.c649277244@nixpkgs.nixlore.dev>
In-Reply-To: <35036@nixpkgs.nixlore.dev>
References: <35036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35036#issuecomment-649277244
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it, it's simple and straightforward. However, as long as we don't have a CAS store, it will restart systemd even if the file contents are the same. 

@ctheune, does it restart a lot, and does it ever cause trouble?
