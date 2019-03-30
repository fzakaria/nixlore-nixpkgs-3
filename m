From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Sat, 30 Mar 2019 11:15:34 +0000
Message-ID: <57169.c478236225@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-478236225
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tm-nihonsuki Yes, it's safe to delete `~/.cache/appimage-run`. You can also look at using   [`appimageTools`](https://github.com/NixOS/nixpkgs/blob/master/doc/functions/appimagetools.xml) for a less temporary setup.
