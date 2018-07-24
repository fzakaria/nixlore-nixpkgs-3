From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Tue, 24 Jul 2018 14:01:42 +0000
Message-ID: <43852.c407417345@nixpkgs.nixlore.dev>
In-Reply-To: <43852@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#issuecomment-407417345
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Of course! Thanks, I hadn't thought of it 🙂

I've updated the PR to more closely match the systemd format and also extended the `toString` support. With the changes we have

```nix
toString (parse "8d 30h 0m 177s 1ms") == "1w 2d 6h 2m 57s 1ms"
```
