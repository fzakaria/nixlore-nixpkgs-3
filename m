From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea-ultimate: idea fails to start when hidpi mode is enabled
Date: Sun, 10 Jan 2016 16:43:03 +0000
Message-ID: <12228.c170366166@nixpkgs.nixlore.dev>
In-Reply-To: <12228@nixpkgs.nixlore.dev>
References: <12228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12228#issuecomment-170366166
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo Thanks. Switching to oraclejdk8 fixed that error message. Hidpi support is still mostly broken, but because some dialogs (like splash) do scale correctly, it's probably more an issue of idea than nixos.
