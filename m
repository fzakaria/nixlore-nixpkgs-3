From: "simonmichael" <simonmichael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not build stack projects that depend on hpack projects
Date: Mon, 27 Apr 2020 16:07:57 +0000
Message-ID: <84820.c620081852@nixpkgs.nixlore.dev>
In-Reply-To: <84820@nixpkgs.nixlore.dev>
References: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820#issuecomment-620081852
X-GitHub-Login: simonmichael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already mentioned by @arianvp, but https://github.com/sol/hpack/pull/381 would help this. hpack really is causing the trouble here.
