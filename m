From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 3.2.1 -> 3.4.2
Date: Tue, 21 Jul 2015 14:20:49 +0000
Message-ID: <8596.c123330900@nixpkgs.nixlore.dev>
In-Reply-To: <8596@nixpkgs.nixlore.dev>
References: <8596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8596#issuecomment-123330900
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat
Sorry for being late. As of now, I am struggling with quite different tasks :-S

I saw you found that you can specify any Qt derivation to the QtCreator one. It was mostly used because Qt4 required the developerBuild option to be enabled. As Qt5 no longer requires it, you might simplify things and directly rely on the default derivation.
