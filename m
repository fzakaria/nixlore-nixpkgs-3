From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 13 Oct 2016 12:06:19 +0000
Message-ID: <16540.c253494629@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-253494629
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your platform plist stuff was exactly the sort of thing I was planning to look into, so this looks great. I'd probably not make a giant literal string (since we have plutil we can generate it on the fly from json which we can generate from pure nix). Very cool stuff! Come on IRC sometime 😄
