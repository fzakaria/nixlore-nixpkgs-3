From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.18.2 -> 1.20.2
Date: Sat, 14 Sep 2019 09:54:23 +0000
Message-ID: <68714.c531466744@nixpkgs.nixlore.dev>
In-Reply-To: <68714@nixpkgs.nixlore.dev>
References: <68714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68714#issuecomment-531466744
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Rework implementation of settings plugins and how profiles are presisted
  to disk. This is a large internal refactoring of the settings plugins that
  allows to migrate a connection profile between plugins.
```
hope this doesn't break l2tp plugin, anyway I will fix it if that's the case.
