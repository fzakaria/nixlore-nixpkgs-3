From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudioWrapper is broken
Date: Tue, 16 Jan 2018 06:18:05 +0000
Message-ID: <33702.c357864039@nixpkgs.nixlore.dev>
In-Reply-To: <33702@nixpkgs.nixlore.dev>
References: <33702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33702#issuecomment-357864039
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance making qt5 one of the `propagatedBuildInputs` of `rstudio` doesn't seem wrong. It's a bit heavy-handed vs making it a dependency of the wrapper directly, but I'm not sure there's a plausible world where dependencies of `rstudio` use a version of Qt that's different from the one used by `rstudio` itself.
