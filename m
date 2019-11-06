From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Wed, 06 Nov 2019 14:35:49 +0000
Message-ID: <72780.c550337205@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550337205
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No correct detect path to sed
```
./configure: line 3831: /nix/store/5bzp9gfa14j4a1rbxxf6d574a4qgmqi9-gnused-4: No such file or directory
```
correct path
```
/nix/store/5bzp9gfa14j4a1rbxxf6d574a4qgmqi9-gnused-4.7/bin/sed
```
