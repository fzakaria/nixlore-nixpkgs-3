From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: set sysconfdir to /run/opengl-driver/etc
Date: Sun, 21 Jan 2018 08:29:17 +0000
Message-ID: <33590.c359232239@nixpkgs.nixlore.dev>
In-Reply-To: <33590@nixpkgs.nixlore.dev>
References: <33590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33590#issuecomment-359232239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override would be possible with minor changes in the code that creates the `/run/opengl-driver*` paths.
