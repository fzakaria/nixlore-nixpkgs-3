From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Fri, 31 Mar 2017 16:00:32 +0000
Message-ID: <24197.c290753759@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-290753759
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, this causes `coq` not to build on Darwin due to the `csdp` dependency.
