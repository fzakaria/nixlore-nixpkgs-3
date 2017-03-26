From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution can't load settings/accounts
Date: Sun, 26 Mar 2017 22:56:14 +0000
Message-ID: <24333.c289323437@nixpkgs.nixlore.dev>
In-Reply-To: <24333@nixpkgs.nixlore.dev>
References: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-289323437
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `dconf` to the system/user environment should suffice so this seems like a bug. May be related to my D-Bus changes, I'll look into it.
