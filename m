From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Thu, 15 Jan 2015 14:55:06 +0000
Message-ID: <4561.c70096703@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-70096703
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please just use the multiple-outputs feature instead of creating a separate package.
Or use some `postInstall` trick to remove the emacs reference in the output.
