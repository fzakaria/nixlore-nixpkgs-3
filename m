From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 14:32:01 +0000
Message-ID: <75054.c565461684@nixpkgs.nixlore.dev>
In-Reply-To: <75054@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#issuecomment-565461684
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @novoxudonoser Try to find some python apps in the collection which use qt and wrap it and you should be able to get an idea as for how to fix your issue.

While the building of the first version of derivation I looked to many examples. And I picked `stdenv.mkDerivation` cause the make file in dupguru is a little "broken" (seems like symlink to python file breaks nixpkgs standart `buildPythonApplication` process ). Rith now I don't have enough knowledge to understand what breaks here. I think more deep research in nix build process and python section can help, and I plan to do it as part of my education process.
