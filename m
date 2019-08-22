From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Thu, 22 Aug 2019 05:10:30 +0000
Message-ID: <65482.c523750315@nixpkgs.nixlore.dev>
In-Reply-To: <65482@nixpkgs.nixlore.dev>
References: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482#issuecomment-523750315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in the process of debugging this it appears I've fixed a separate issue https://github.com/NixOS/nixpkgs/pull/65482/commits/e34de045b65ac7b812d980df85204644baeb60c9 that doesn't produce the effects I wanted.

With the paths corrected in the script this still occurs.

I've tried actually disabling `wrapQtAppsHook` from exporting `XDG*` variables by commenting it out and I didn't eliminate the issue, so perhaps this isn't caused from the wrapping?

##### are there environment variables I can set to get debug messages?
