From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Sun, 31 Mar 2019 00:17:40 +0000
Message-ID: <57837.c478300582@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-478300582
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit the patch to make the flag opt-in, rather than opt-out

I think it would be good not to hard - code any device whitelist into chromium, so this option seems best to me (or rather: create a patch, applying on top of the common - distro one)

Multiple chromium builds are out of the question, unless we can find a cheap way to derive them from a single nix build.
