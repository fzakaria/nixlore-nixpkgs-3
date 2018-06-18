From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] multiple-outputs: always build static libraries
Date: Mon, 18 Jun 2018 21:01:38 +0000
Message-ID: <41935.c398194458@nixpkgs.nixlore.dev>
In-Reply-To: <41935@nixpkgs.nixlore.dev>
References: <41935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41935#issuecomment-398194458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that by default enabling one would disable the other.  `enableStatic` sounds fine to me, but I don't have a strong preference.
