From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Thu, 02 Aug 2018 06:22:48 +0000
Message-ID: <38231.c409819417@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-409819417
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to replace the electron binary
```
rm node_modules/electron/dist/electron
ln -s $(which electron) node_modules/electron/dist/
```
