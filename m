From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Wed, 01 Jan 2014 20:48:42 +0000
Message-ID: <1187.c31429941@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-31429941
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's not a problem to compile gcc on a PaX-enabled kernel, that's what I did before it was properly PaX-marked.

If not properly marked, gcc only segfaults under a PaX kernel when using precompiled headers, and AFAICT gcc does not use that feature when compiling itself.
