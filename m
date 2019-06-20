From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi-mysql: Fix linking issue
Date: Thu, 20 Jun 2019 07:01:22 +0000
Message-ID: <63547.c503903312@nixpkgs.nixlore.dev>
In-Reply-To: <63547@nixpkgs.nixlore.dev>
References: <63547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63547#issuecomment-503903312
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer if some sane detection worked, e.g. via pkg-config, but let's at least fix the regression fast.
