From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip: can't process non-object and non-archive file
Date: Thu, 11 Jun 2015 09:01:03 +0000
Message-ID: <8281.c111050514@nixpkgs.nixlore.dev>
In-Reply-To: <8281@nixpkgs.nixlore.dev>
References: <8281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8281#issuecomment-111050514
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to worry, as strip is tried on all executable files by default. It only generates annoying messages but causes no real problems AFAIK.
