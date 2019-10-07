From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Mon, 07 Oct 2019 00:15:59 +0000
Message-ID: <70544.c538803190@nixpkgs.nixlore.dev>
In-Reply-To: <70544@nixpkgs.nixlore.dev>
References: <70544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544#issuecomment-538803190
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace: I briefly tried it out running the beginning of the build on NixOS by overriding `stdenv` with `pkgs.clangStdenv` for both and it did not immediately die. But I'm currently traveling and don't have access to a machine sufficiently snappy to run those compiles fast enough.
