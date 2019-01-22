From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 22 Jan 2019 10:18:59 +0000
Message-ID: <53901.c456346075@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-456346075
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool concept.

PS: in the nix script you put in the description, is this line correct?

```
sed -i -e 's#DESTDIR#out#g' Make.rules
```

instead of:


```
sed -i -e 's#DESTDIR#$out#g' Make.rules
```
