From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing package fails to build (regression from 79b94624)
Date: Tue, 11 Dec 2018 12:06:38 +0000
Message-ID: <51825.c446179703@nixpkgs.nixlore.dev>
In-Reply-To: <51825@nixpkgs.nixlore.dev>
References: <51825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51825#issuecomment-446179703
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package should use `buildGoPackage`.
