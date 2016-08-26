From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash sources /etc/bashrc
Date: Fri, 26 Aug 2016 13:54:30 +0000
Message-ID: <16907.c242741738@nixpkgs.nixlore.dev>
In-Reply-To: <16907@nixpkgs.nixlore.dev>
References: <16907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16907#issuecomment-242741738
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, this is to ensure that the environment is properly initialised in all cases on NixOS (including e.g. when logging in via `ssh host <command>`). It might not be necessary (anymore), but this would have to be checked carefully to prevent introducing any regressions.
