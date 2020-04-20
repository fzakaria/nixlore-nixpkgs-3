From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Mon, 20 Apr 2020 08:47:37 +0000
Message-ID: <85542.c616404192@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-616404192
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO we should have the bootstrap chain in nixpkgs even if we just use it to build "binary" seeds every now and then. It at least empowers us to bootstrap rustc if needed. We do not rely on upstream binaries anymore. I don't know how the story around that with your GCC seeds looks like but we can probably do something similar here?
