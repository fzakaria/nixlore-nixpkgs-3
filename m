From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Tue, 01 May 2018 14:03:16 +0000
Message-ID: <37703.c385678063@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-385678063
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, @castilma could you try running LibreOffice (unwrapped) in a more or less minimal environment, maybe `nix-shell --pure`? Is the problem still there?
