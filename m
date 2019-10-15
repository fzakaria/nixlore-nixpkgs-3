From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-environment: prepend wrapperDir to PATH
Date: Tue, 15 Oct 2019 11:20:56 +0000
Message-ID: <70430.c542164265@nixpkgs.nixlore.dev>
In-Reply-To: <70430@nixpkgs.nixlore.dev>
References: <70430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70430#issuecomment-542164265
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works at least. We should probably take a look at only specifying wrapperDir once in such a way that both shell and system environments picks it up correctly, but lets do that later.
