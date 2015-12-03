From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam has no .desktop file
Date: Thu, 03 Dec 2015 21:49:01 +0000
Message-ID: <11433.c161794893@nixpkgs.nixlore.dev>
In-Reply-To: <11433@nixpkgs.nixlore.dev>
References: <11433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11433#issuecomment-161794893
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich I've fixed that along with a bunch of other things. To update the runtime you need to run the script inside `update-runtime-shell.nix`. It also needs unstable Nix version; I've fixed the shell to bring it into environment. I'll push the fixes after runtime finishes updating.
