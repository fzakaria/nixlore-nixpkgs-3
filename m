From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchfile: remove unused file
Date: Sat, 29 Oct 2016 12:07:18 +0000
Message-ID: <19960.c257088066@nixpkgs.nixlore.dev>
In-Reply-To: <19960@nixpkgs.nixlore.dev>
References: <19960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19960#issuecomment-257088066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, if implementing this, it would be better to use a fixed-output derivation (instead of checking the hash manually).
