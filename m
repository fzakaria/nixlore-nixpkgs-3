From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.msgpack: 0.6.2 -> 1.0.0
Date: Wed, 26 Feb 2020 20:08:41 +0000
Message-ID: <80934.c591618821@nixpkgs.nixlore.dev>
In-Reply-To: <80934@nixpkgs.nixlore.dev>
References: <80934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80934#issuecomment-591618821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, the python package set can't really handle many version at the same time. The package set become incoherent if they are present in the same environment. (only one will be imported, and other other will not)
