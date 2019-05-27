From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Mon, 27 May 2019 17:37:01 +0000
Message-ID: <50329.c496272766@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-496272766
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguibert No, I didn't manage to get that, and used `patchelf` instead to replace the libc linked into the executable in e.g. `postBuild`.
