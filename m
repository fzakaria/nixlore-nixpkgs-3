From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add sup expression
Date: Thu, 13 Jun 2013 04:14:04 +0000
Message-ID: <610.c19371165@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610#issuecomment-19371165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was reading the diff badly. In that case, it's better use "] ++ libiconvOrEmpty" instead of "libiconv ]", because on glibc platforms it's an unnecessary dependency.
