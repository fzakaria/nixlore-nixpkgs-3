From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `libreoffice` with `gdb` in `buildInputs` could be useful
Date: Thu, 08 Sep 2016 13:01:09 +0000
Message-ID: <18431.c245589407@nixpkgs.nixlore.dev>
In-Reply-To: <18431@nixpkgs.nixlore.dev>
References: <18431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18431#issuecomment-245589407
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiment shows that `gdb` in `buildInputs` doesn't affect the run-time closure.
