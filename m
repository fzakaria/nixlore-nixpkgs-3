From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Thu, 21 Feb 2019 16:33:44 +0000
Message-ID: <56106.c466068525@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-466068525
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like it is aws-c-common that is doing this. Maybe we can just disable those tests?
