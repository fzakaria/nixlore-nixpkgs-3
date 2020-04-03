From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Fri, 03 Apr 2020 17:14:23 +0000
Message-ID: <83896.c608558817@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-608558817
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @aanderse I've now added a `php.withExtensions` to provide a simpler interface when the additional config option provided by `php.buildEnv` is unnecessary.

I also renamed exts to extensions in `php.buildEnv` and rewrote some of the documentation.

Me and @etu now feel like this is done and that all raised concerns have been addressed.
