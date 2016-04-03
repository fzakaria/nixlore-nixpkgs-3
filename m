From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: use a better relaxng validation tool #4966
Date: Sun, 03 Apr 2016 10:04:11 +0000
Message-ID: <14320.c204932110@nixpkgs.nixlore.dev>
In-Reply-To: <14320@nixpkgs.nixlore.dev>
References: <14320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14320#issuecomment-204932110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disadvantage of this is that the locations are reported against a file that is non-existent in sources, so it's nontrivial to track the errors back.
