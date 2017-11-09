From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Thu, 09 Nov 2017 03:27:14 +0000
Message-ID: <31357.c343036681@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343036681
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is no longer necessary to create a temporary symlink farm when building Qt 5 packages.

This is very welcome! Am I reading it right that you've accomplished this primarily with `fixQtModulePaths` and `fixQtBuiltinPaths`?
