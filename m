From: "faretek1" <faretek1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Thu, 24 Dec 2026 11:25:02 +0000
Message-ID: <603413.c8031267598@nixpkgs.nixlore.dev>
In-Reply-To: <603413@nixpkgs.nixlore.dev>
References: <603413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603413#issuecomment-8031267598
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that I should probably use `finalAttrs` instead of `rec`. The derivation still evaluates to the exact same result
