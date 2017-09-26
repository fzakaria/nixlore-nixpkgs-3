From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyCharm Python debugger CPython extension fails on NixOS
Date: Tue, 26 Sep 2017 16:47:04 +0000
Message-ID: <29807.c332261995@nixpkgs.nixlore.dev>
In-Reply-To: <29807@nixpkgs.nixlore.dev>
References: <29807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29807#issuecomment-332261995
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether the issue really is the lack of the `SHELL` variable, but in any case, it won't be able to install the extension because the store is read-only.
