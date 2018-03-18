From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 15:22:27 +0000
Message-ID: <37309.c374007709@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374007709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

59 won't build this way:
```
configure: error: you don't have NSS installed or your version is too old
```
