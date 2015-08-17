From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler_HEAD: hash problems due to #8567
Date: Mon, 17 Aug 2015 08:50:04 +0000
Message-ID: <9005.c131734252@nixpkgs.nixlore.dev>
In-Reply-To: <9005@nixpkgs.nixlore.dev>
References: <9005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9005#issuecomment-131734252
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me on master, probably since 0f21f3e00bf, but the essence is that `leaveDotGit` is still problematic #8567. EDITED wrong commit hash.
