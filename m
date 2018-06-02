From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Sat, 02 Jun 2018 16:16:01 +0000
Message-ID: <41392.c394098524@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-394098524
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on my machine. But it looks like your root channel is not up to date (May 26) and your user channel is even older (Mar 17). Just guessing, but the error could be caused by incompatible versions in system and user  channel. Please update both system and user channel to current version, reinstall cheese and try again.
