From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Tue, 13 Dec 2016 12:49:37 +0000
Message-ID: <6652.c266730307@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-266730307
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Travis sets hard limit of 4MB log size that we frequently go over.

Filtering the output through `tail` might be a nice way.
