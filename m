From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Mon, 07 Oct 2019 01:57:04 +0000
Message-ID: <70544.c538814414@nixpkgs.nixlore.dev>
In-Reply-To: <70544@nixpkgs.nixlore.dev>
References: <70544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544#issuecomment-538814414
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, but you know what - I looked at the log again, and I got misled by the warning about the wrong flag. This does not actually seem to cause issues with the build itself (at least log length due to warning does not seem problematic either at this stage) so I guess it's a "nice to make it cleaner" but did not actually break the builds. Really sorry for the hassle, my bad :(
