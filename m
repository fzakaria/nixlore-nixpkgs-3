From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python bindings should be in a separate output
Date: Mon, 21 Nov 2016 17:02:51 +0000
Message-ID: <20516.c261999841@nixpkgs.nixlore.dev>
In-Reply-To: <20516@nixpkgs.nixlore.dev>
References: <20516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20516#issuecomment-261999841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that example the bindings seem hard-coded to the `python2` passed to the original build. In general I don't see how you intend them to react to pythonXXPackages version.
