From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update packet python
Date: Tue, 04 Jun 2019 16:29:23 +0000
Message-ID: <62265.c498745893@nixpkgs.nixlore.dev>
In-Reply-To: <62265@nixpkgs.nixlore.dev>
References: <62265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62265#issuecomment-498745893
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yep I've seen all three flavors. IMO python.pkgs would make more sense for 2&3 compatible packages since pythonPackages.$foo refers to the python2 version atm and python3Packages is python3, so there doesn't seem to be one prefix to indicate both versions well. But, this is probably not the place to change convention :D.
