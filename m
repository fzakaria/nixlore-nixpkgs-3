From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.OpenGLRaw` fails to compile on darwin
Date: Thu, 17 Mar 2016 18:33:48 +0000
Message-ID: <13151.c198022967@nixpkgs.nixlore.dev>
In-Reply-To: <13151@nixpkgs.nixlore.dev>
References: <13151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13151#issuecomment-198022967
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error

> ld: framework not found OpenGL

suggests that your machine lacks the OpenGL framework, thus linking fails. I don't think that this a Nix issue per se.
