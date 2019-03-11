From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing is outdated
Date: Mon, 11 Mar 2019 10:48:11 +0000
Message-ID: <57170.c471491125@nixpkgs.nixlore.dev>
In-Reply-To: <57170@nixpkgs.nixlore.dev>
References: <57170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57170#issuecomment-471491125
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did something change in the go packaging process?

it was missing the [`goDeps` attribute](https://nixos.org/nixpkgs/manual/#sec-language-go); because syncthing doesn't vendor its dependencies anymore, and uses go modules instead https://github.com/syncthing/syncthing/pull/5384
