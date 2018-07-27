From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scrcpy: init at 1.2
Date: Fri, 27 Jul 2018 13:57:49 +0000
Message-ID: <44101.c408426574@nixpkgs.nixlore.dev>
In-Reply-To: <44101@nixpkgs.nixlore.dev>
References: <44101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44101#issuecomment-408426574
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried quickly but I think I can build it by creating a subPackage and calling `androidenv.buildGradleApp`, but I don't know what license to choose then because `androidenv.buildGradleApp` make a package with an unfree license

Is there another way to do it ?
If not do I build it from source ?
