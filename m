From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 71: imagemagick-6.9.9-34: 4 advisories
Date: Fri, 01 Nov 2019 15:51:15 +0000
Message-ID: <64178.c548840149@nixpkgs.nixlore.dev>
In-Reply-To: <64178@nixpkgs.nixlore.dev>
References: <64178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64178#issuecomment-548840149
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog seems upstream is still supporting imagemagick 6, and there seem to be a lot of applications still relying on it - 7 introduced some API breakages. See https://github.com/NixOS/nixpkgs/issues/70099 for a discussion around that.
