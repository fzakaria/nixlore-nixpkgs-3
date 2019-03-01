From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found fails to suggest correct output to install
Date: Fri, 01 Mar 2019 14:09:41 +0000
Message-ID: <56576.c468676598@nixpkgs.nixlore.dev>
In-Reply-To: <56576@nixpkgs.nixlore.dev>
References: <56576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56576#issuecomment-468676598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(b) seems too restrictive, for example in this particular `dig` case.  EDIT: I mean, in this case we have the `dnsutils` alias if you use it directly, but that apparently gets filtered as a duplicate of `bind`.
