From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to depend on SDL2 (libGL error)
Date: Sun, 10 Jun 2018 10:22:19 +0000
Message-ID: <41620.c396037784@nixpkgs.nixlore.dev>
In-Reply-To: <41620@nixpkgs.nixlore.dev>
References: <41620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41620#issuecomment-396037784
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #37369, the libGL.so libraries are no longer in `/run/opengl-driver/lib/libGL.so`, they are now in `${libGL}/lib/libGL.so`.
