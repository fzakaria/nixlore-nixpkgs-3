From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Can't find efibootmgr
Date: Wed, 31 Jul 2019 17:23:53 +0000
Message-ID: <65658.c516943039@nixpkgs.nixlore.dev>
In-Reply-To: <65658@nixpkgs.nixlore.dev>
References: <65658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65658#issuecomment-516943039
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're already wrapping the executables with `wrapProgram`, why not set the `PATH` instead of patching?
