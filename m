From: "wilhelmy" <wilhelmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Fri, 19 Aug 2022 12:31:58 +0000
Message-ID: <7307.c1220620207@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-1220620207
X-GitHub-Login: wilhelmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarification, it seems possible to fix this issue by patching `ctypes.util.find_library` to return the full path?
Should we contact upstream about possible side-effects?
