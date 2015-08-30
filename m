From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] Collection of core package updates with breaking changes
Date: Sun, 30 Aug 2015 07:05:55 +0000
Message-ID: <9543.c136094089@nixpkgs.nixlore.dev>
In-Reply-To: <9543@nixpkgs.nixlore.dev>
References: <9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9543#issuecomment-136094089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcc5 which sets the c and c++ standard to c11 and c++11 by default up from 89

I wonder if it's easier to override this in stdenv so that the default standard remains as before. It might take some time before most upstreams adapt to this behavior.
