From: "dankegel" <dankegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make Meson aware of include directories and library paths
Date: Mon, 25 May 2020 19:27:05 +0000
Message-ID: <86159.c633692622@nixpkgs.nixlore.dev>
In-Reply-To: <86159@nixpkgs.nixlore.dev>
References: <86159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86159#issuecomment-633692622
X-GitHub-Login: dankegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've probably experimented with setting -L etc. in LDFLAGS; meson would honor those, I think.  Is a meson change still needed now that https://github.com/mesonbuild/meson/pull/7103 has landed?
