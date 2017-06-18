From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 18 Jun 2017 07:19:18 +0000
Message-ID: <26511.c309261418@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-309261418
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set the NixOS option `security.chromiumSuidSandbox.enable` to
`true` and the sysctl parameter `user.max_user_namespaces` back to
`0`, and Chromium seems to work.
