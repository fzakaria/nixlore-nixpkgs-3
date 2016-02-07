From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws_shell: init at 0.1.0
Date: Sun, 07 Feb 2016 04:54:05 +0000
Message-ID: <12824.c180945815@nixpkgs.nixlore.dev>
In-Reply-To: <12824@nixpkgs.nixlore.dev>
References: <12824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12824#issuecomment-180945815
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, although it is indeed fine to have multiple versions of things we do try to avoid it. It's more stuff to keep up to date, test, and patch when issues are found.

The 0.52 thing came from https://github.com/awslabs/aws-shell/commit/91a0d8a9b00ba8315e935b31635df5f0e1176dd5, which might not be as crucial as it sounds.
