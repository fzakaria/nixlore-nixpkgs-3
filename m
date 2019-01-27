From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix egg installation by preserving compiled libdir
Date: Sun, 27 Jan 2019 01:15:52 +0000
Message-ID: <54109.c457880287@nixpkgs.nixlore.dev>
In-Reply-To: <54109@nixpkgs.nixlore.dev>
References: <54109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54109#issuecomment-457880287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'm not on NixOS and my `/nix/store` isn't read-only

A writable store isn't turned on by default, and with good reason, because this breaks a lot of good things on Nix! I really suggest you to turn this setting back, because this just causes problems for others when you contribute, as seen from here.
