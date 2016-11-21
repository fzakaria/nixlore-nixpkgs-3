From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pugixml: fix darwin build
Date: Mon, 21 Nov 2016 19:18:17 +0000
Message-ID: <20616.c262038249@nixpkgs.nixlore.dev>
In-Reply-To: <20616@nixpkgs.nixlore.dev>
References: <20616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20616#issuecomment-262038249
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question: how do we not have `long long` on Darwin? That really surprises me...

Also, if we really don't (doesn't the configure script try to figure out if it works automatically?), shouldn't this disable the `PUGIXML_HAS_LONG_LONG` variable rather than patching the CMakeLists file?
