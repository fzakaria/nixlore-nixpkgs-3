From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beret: Fix build on darwin
Date: Sat, 07 Sep 2013 06:18:03 +0000
Message-ID: <923.c23982523@nixpkgs.nixlore.dev>
In-Reply-To: <923@nixpkgs.nixlore.dev>
References: <923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/923#issuecomment-23982523
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite a lot of changes at once.

Is there a particular reason why you update sdl-image to 2.x and leave the rest at 1.2.x? I don't know how intrusive is this major SDL update, but it seems better to keep the (major) versions in sync.
