From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle "eager NixOS options" differently
Date: Wed, 29 Mar 2017 07:55:23 +0000
Message-ID: <24167.c290012628@nixpkgs.nixlore.dev>
In-Reply-To: <24167@nixpkgs.nixlore.dev>
References: <24167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24167#issuecomment-290012628
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the exact point there?  Just the order of commands in the activation script or "environment" during evaluation/build of the system.

I don't think activation is atomic as it is now, but you can always (try to) re-activate the original system in case something fails, at least theoretically.
