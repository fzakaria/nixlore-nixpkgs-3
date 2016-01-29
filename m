From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 12:56:42 +0000
Message-ID: <12668.c176741183@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176741183
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: how did you determine that 32-bit fontconfig needs its own caches? So far we were sharing them without any problems, I believe.
