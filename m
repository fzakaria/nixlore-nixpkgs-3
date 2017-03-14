From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: branches for channels
Date: Tue, 14 Mar 2017 18:01:26 +0000
Message-ID: <23896.c286508276@nixpkgs.nixlore.dev>
In-Reply-To: <23896@nixpkgs.nixlore.dev>
References: <23896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23896#issuecomment-286508276
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do:

```
$ git remote add channels https://github.com/NixOS/nixpkgs-channels
$ git fetch channels
$ git checkout nixos-unstable
```
