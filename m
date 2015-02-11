From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Wed, 11 Feb 2015 17:51:46 +0000
Message-ID: <6303.c73928501@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-73928501
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be better supported by nix as a primop @edolstra ? Just writing the file, then if one wants chmod +x and a directory, that would be still be `writeTextFile` using the primop.
