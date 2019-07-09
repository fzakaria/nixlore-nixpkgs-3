From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] [WIP] Update Azure sdk
Date: Tue, 09 Jul 2019 01:35:33 +0000
Message-ID: <63612.c509452133@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612#issuecomment-509452133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh what's your opinion on making a `buildAzurePythonPackage` and `buildAzureMgmtPythonPackage` where I make all the namespace changes generically over the packages. Getting really tired of all the postPatch and postInstall hooks.
