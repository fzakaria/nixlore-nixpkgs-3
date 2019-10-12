From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kazam package broken on unstable
Date: Sat, 12 Oct 2019 19:53:52 +0000
Message-ID: <71031.c541356533@nixpkgs.nixlore.dev>
In-Reply-To: <71031@nixpkgs.nixlore.dev>
References: <71031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71031#issuecomment-541356533
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually a regression from `strictDeps` being enabled in `buildPythonPackage`.
See #56943, fixes are like https://github.com/NixOS/nixpkgs/commit/a203bc741e59fd54475aaa0327acc08efde6a444.
