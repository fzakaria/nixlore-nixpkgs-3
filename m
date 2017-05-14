From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sun, 14 May 2017 14:02:36 +0000
Message-ID: <25763.c301315428@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301315428
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh I agree, as it can become very difficult and time intensive to keep large/complicated projects (like glusterfs, packaging which I found this issue) patched.

Note that expressions inside Nixpkgs should patch references to libraries when possible, instead of wrapping `LD_LIBRARY_PATH`.
