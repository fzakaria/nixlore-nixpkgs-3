From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage-packages: keep versioned aliases for default packages
Date: Tue, 19 Jul 2016 20:48:45 +0000
Message-ID: <14643.c233760876@nixpkgs.nixlore.dev>
In-Reply-To: <14643@nixpkgs.nixlore.dev>
References: <14643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14643#issuecomment-233760876
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I think you're misunderstanding. This ticket is not about keeping old versions, but about providing a versioned package name, even for the default versions. Right now, future versions are named like `xyz_1_23`, but when they become default, they lose the suffix and are named like `xyz`. This is a problem for dependents, that are maintained manually. This ticket is about keeping a versioned alias, even for the default versions. This won't affect closure size at all. Please consider reopening and fixing this.
