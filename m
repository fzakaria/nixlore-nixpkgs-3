From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Thu, 19 May 2022 12:47:35 +0000
Message-ID: <56943.c1131643663@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, boy. It's been a long time so I don't remember. I'm assuming it was fixed in https://github.com/NixOS/nixpkgs/pull/57385

That's adding it to both `nativeBuildInputs` and `buildInputs`, which is if I recall correctly indeed the recommended way to work with it for now.
