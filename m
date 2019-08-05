From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: debugger won't start for dotnet project
Date: Mon, 05 Aug 2019 12:29:02 +0000
Message-ID: <55435.c518214068@nixpkgs.nixlore.dev>
In-Reply-To: <55435@nixpkgs.nixlore.dev>
References: <55435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55435#issuecomment-518214068
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly got fixed by upgrading dotnet-sdk. I now use version 2.2.401 from https://github.com/NixOS/nixpkgs/pull/66057 and debugger starts for me without the workaround.
