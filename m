From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity-tools.buildImage: FATAL: shell /bin/sh doesn't exist in container
Date: Thu, 30 Jan 2020 23:46:27 +0000
Message-ID: <78811.c580514996@nixpkgs.nixlore.dev>
In-Reply-To: <78811@nixpkgs.nixlore.dev>
References: <78811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78811#issuecomment-580514996
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding this bug! I've patched it in my fork (bf25d312c43ca1483acc5baa6a5dfc0ac8cba28f), would you be able to test it?
