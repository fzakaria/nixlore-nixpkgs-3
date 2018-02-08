From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle dist - Failed to load native library 'libnative-platform.so' for Linux amd64
Date: Thu, 08 Feb 2018 01:00:15 +0000
Message-ID: <34707.c363966577@nixpkgs.nixlore.dev>
In-Reply-To: <34707@nixpkgs.nixlore.dev>
References: <34707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34707#issuecomment-363966577
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try setting `$GRADLE_USER_HOME` (as per #20802)?
I wonder if you're just running into the missing `$HOME` directory.
That would be the only thing I can think of...
