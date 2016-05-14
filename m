From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE: update Plasma and Applications
Date: Sat, 14 May 2016 15:33:15 +0000
Message-ID: <15453.c219226563@nixpkgs.nixlore.dev>
In-Reply-To: <15453@nixpkgs.nixlore.dev>
References: <15453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15453#issuecomment-219226563
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you build everything, i.e.

```
$ nix-build -A kde5.plasma
$ nix-build -A kde5.applications
```

or just test the updated desktop?
