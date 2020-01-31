From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pick-colour-picker: icon missing
Date: Fri, 31 Jan 2020 02:01:08 +0000
Message-ID: <78484.c580548165@nixpkgs.nixlore.dev>
In-Reply-To: <78484@nixpkgs.nixlore.dev>
References: <78484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78484#issuecomment-580548165
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on pantheon nixos-unstable, seems to work
![screenshot](https://user-images.githubusercontent.com/7735145/73506415-ca56c280-43d5-11ea-81dc-8f79c37b3b00.png)

The problem is probably that it's not in your environment.systemPackages. Unsure if this is a bug then :thinking:
