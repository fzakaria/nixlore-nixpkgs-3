From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [python] ctypes.util.find_library should return full path to the library
Date: Tue, 24 Nov 2015 17:35:05 +0000
Message-ID: <7307.c159350232@nixpkgs.nixlore.dev>
In-Reply-To: <7307@nixpkgs.nixlore.dev>
References: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307#issuecomment-159350232
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe all the code using `find_library` without an absolute path is broken, regardless. However for `c` it might be hardcoded to the nix path.
