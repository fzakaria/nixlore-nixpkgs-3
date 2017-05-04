From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some documentation on finding/getting an editor after installation
Date: Thu, 04 May 2017 11:33:16 +0000
Message-ID: <25376.c299160296@nixpkgs.nixlore.dev>
In-Reply-To: <25376@nixpkgs.nixlore.dev>
References: <25376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25376#issuecomment-299160296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps add `environment.variables."EDITOR" = "${pkgs.nano}/bin/nano";` to the template?
But I saw that we also have `programs.vim.defaultEditor` and `services.emacs.defaultEditor`.
