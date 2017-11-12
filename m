From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atd not starting
Date: Sun, 12 Nov 2017 10:26:09 +0000
Message-ID: <31485.c343727059@nixpkgs.nixlore.dev>
In-Reply-To: <31485@nixpkgs.nixlore.dev>
References: <31485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31485#issuecomment-343727059
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `/var/spool` exists on your system?

It looks like the same issue  `services.locate` has with creating `/var/cache`
