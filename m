From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Thu, 16 Apr 2015 19:14:21 +0000
Message-ID: <7307.c93818530@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-93818530
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but we should `find_library` to return fullpath.

As I said, Python docs state that on Linux `find_library` returns just the filename, so patching it this way might break things…
