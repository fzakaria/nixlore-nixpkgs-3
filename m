From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: Fix #74258
Date: Wed, 27 Nov 2019 04:39:48 +0000
Message-ID: <74265.c558925209@nixpkgs.nixlore.dev>
In-Reply-To: <74265@nixpkgs.nixlore.dev>
References: <74265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74265#issuecomment-558925209
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a pure nix-shell I see the following in the logs
`/home/worldofpeace/.local/share/next/next-gtk-webkit.log`
```
Failed to load TLS database: Failed to load system trust store: Error while reading file.
```

when visiting `google.com`. Not other websites though.

As this has been reported upstream, I'm going to assume it's a bug
* https://github.com/atlas-engineer/next/issues/296
