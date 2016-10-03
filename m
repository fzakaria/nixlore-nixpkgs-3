From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC cannot print its configuration options
Date: Mon, 03 Oct 2016 00:39:09 +0000
Message-ID: <19151.c251007275@nixpkgs.nixlore.dev>
In-Reply-To: <19151@nixpkgs.nixlore.dev>
References: <19151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19151#issuecomment-251007275
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that all the bootstrap tools are listed in the arguments to `configure`?  The transitive ones would certainly not be there, and the direct ones might simply be detected using the PATH.
