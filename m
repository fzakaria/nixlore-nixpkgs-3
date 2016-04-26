From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: disable tests
Date: Tue, 26 Apr 2016 07:22:53 +0000
Message-ID: <14982.c214650923@nixpkgs.nixlore.dev>
In-Reply-To: <14982@nixpkgs.nixlore.dev>
References: <14982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14982#issuecomment-214650923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC this failure is prevented by sandboxing, but we don't have that on by default, so we probably should merge this (to staging).
