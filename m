From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 04:48:45 +0000
Message-ID: <44217.c409093548@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409093548
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, it looks like neither this package nor #33270 actually managed to get the gtk-doc output into `$out`, even when it was built; we both should have had `outputDevdoc = 'out'`. Fixed now...
