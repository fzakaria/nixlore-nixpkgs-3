From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: init at 2.0.0
Date: Fri, 10 Apr 2020 17:03:25 +0000
Message-ID: <84898.c612122907@nixpkgs.nixlore.dev>
In-Reply-To: <84898@nixpkgs.nixlore.dev>
References: <84898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84898#issuecomment-612122907
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Not wrapping in this app would make this package dependent on https://github.com/NixOS/nixpkgs/issues/84913 being fixed. I recommend just adding a todo and reference to the issue in code, and in the thread.

Edit: Sorry, I should make it clear that you actually should use `wrapGAppsHook`.
