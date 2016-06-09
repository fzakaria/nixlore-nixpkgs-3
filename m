From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Thu, 09 Jun 2016 14:09:10 +0000
Message-ID: <16026.c224905960@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224905960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $XDG_CONFIG_HOME is not set on my system. Should it be?

No, it's defined [in standards](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html) that `$HOME/.config` is the default value.
