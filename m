From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove stdenv.isBSD
Date: Tue, 24 Feb 2015 17:57:15 +0000
Message-ID: <6528.c75809477@nixpkgs.nixlore.dev>
In-Reply-To: <6528@nixpkgs.nixlore.dev>
References: <6528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6528#issuecomment-75809477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem I see: it's unclear what `isBSD` is actually supposed to mean, except that anyone can have a look at the current set of included platforms. I agree that particular feature flags of type `stdenv ? glibc` are likely to be more useful.
