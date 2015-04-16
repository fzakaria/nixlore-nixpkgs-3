From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Thu, 16 Apr 2015 18:24:14 +0000
Message-ID: <7307.c93807957@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-93807957
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin for now set `DYLD_LIBRARY_PATH` to point to `${libnfc}/lib` will do, but we should `find_library` to return fullpath.
