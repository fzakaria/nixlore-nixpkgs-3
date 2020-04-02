From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Thu, 02 Apr 2020 20:28:27 +0000
Message-ID: <83896.c608082447@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-608082447
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed d58b03db4b5922227712869289ccca6788faed9b.

I did split up `php.packages` to `php.packages` and `php.extensions` where `php.packages.exts` is merged into `php.extensions`.

`php.packages` is intended for packages that is meant for human interaction while `php.extensions` is meant for extensions for the language.

I've also updated the documentation and releasenotes on this in this very same commit.

So now we have clear separation between extensions and packages.
