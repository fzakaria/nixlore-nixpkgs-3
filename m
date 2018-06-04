From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.XMLParser fails to cross-compile
Date: Mon, 04 Jun 2018 03:39:01 +0000
Message-ID: <36675.c394226124@nixpkgs.nixlore.dev>
In-Reply-To: <36675@nixpkgs.nixlore.dev>
References: <36675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36675#issuecomment-394226124
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I'm reverting 54a13b07d5925c8e890e0d9aaa0842cd7ae0d8d6 locally as a workaround. That commit broke @shlevy's work on cross compiling NixOS.
