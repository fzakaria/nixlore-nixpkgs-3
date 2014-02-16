From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Sun, 16 Feb 2014 17:43:35 +0000
Message-ID: <1455.c35204543@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35204543
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explanation: each package will have its own gschemas.compiled, but in envs (sets of packages) there would be another one for the whole set. For system envs we already do this with icon caches.
