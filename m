From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: solaar 0.9.2
Date: Sat, 30 Jan 2016 07:00:50 +0000
Message-ID: <12685.c177090488@nixpkgs.nixlore.dev>
In-Reply-To: <12685@nixpkgs.nixlore.dev>
References: <12685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12685#issuecomment-177090488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the python+gtk stuff need `$GI_TYPELIB_PATH` at runtime for introspection to work. At least I thought that was why the wrappers were there.
