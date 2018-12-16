From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.33 -> 1.34
Date: Sun, 16 Dec 2018 19:43:33 +0000
Message-ID: <52356.c447670034@nixpkgs.nixlore.dev>
In-Reply-To: <52356@nixpkgs.nixlore.dev>
References: <52356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52356#issuecomment-447670034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to add `wrapGAppsHook`, we should switch to `gtk3` since the hook will already pull it to closure. No use of depending on both.
