From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to depend on SDL2 (libGL error)
Date: Thu, 07 Jun 2018 23:30:19 +0000
Message-ID: <41620.c395597710@nixpkgs.nixlore.dev>
In-Reply-To: <41620@nixpkgs.nixlore.dev>
References: <41620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41620#issuecomment-395597710
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then your `LD_LIBRARY_PATH` environment variable should contain `/run/opengl-driver/lib:/run/opengl-driver-32/lib` with `libGL.so.1` in both of them. Is that so?
