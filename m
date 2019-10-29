From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson does not run tests in buildPythonPackage
Date: Tue, 29 Oct 2019 13:18:08 +0000
Message-ID: <47390.c547414605@nixpkgs.nixlore.dev>
In-Reply-To: <47390@nixpkgs.nixlore.dev>
References: <47390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47390#issuecomment-547414605
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that `buildPythonPackage` is implemented using setup hooks, it does not provide a default `checkPhase` anymore, although by default `setuptoolsCheckHook` is included that provides one.
