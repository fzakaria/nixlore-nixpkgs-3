From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pyqt5: upgrade and solve qml issue
Date: Sat, 03 Aug 2019 12:58:12 +0000
Message-ID: <65836.c517922844@nixpkgs.nixlore.dev>
In-Reply-To: <65836@nixpkgs.nixlore.dev>
References: <65836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65836#issuecomment-517922844
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering if adding the target dependencies to nativeBuildInputs really is the right thing, it detected qml just fine before, so what broke it?

Yes, I don't like it either. Maybe `strictDeps = true;`? I have not checked it.
