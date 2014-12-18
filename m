From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attic: fix path to OPENSSL headers.
Date: Thu, 18 Dec 2014 07:54:52 +0000
Message-ID: <5374.c67451986@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374#issuecomment-67451986
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `meta.platforms` and ideally `.maintainers` as well? Otherwise packages tend to break after some time without anyone noticing.
