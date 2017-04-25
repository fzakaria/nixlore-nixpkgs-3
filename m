From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: go: cycle detected in the references of ... (a private go package)
Date: Tue, 25 Apr 2017 08:47:18 +0000
Message-ID: <18131.c296962601@nixpkgs.nixlore.dev>
In-Reply-To: <18131@nixpkgs.nixlore.dev>
References: <18131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18131#issuecomment-296962601
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi y'all I ran into this with a private package too.

It feels like `buildGoPackage` should name its outputs `dev` and `out` instead of `out` and `bin`?
