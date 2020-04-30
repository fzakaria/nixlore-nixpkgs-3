From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix doctest matrix_double_dense is_unitary
Date: Thu, 30 Apr 2020 09:02:58 +0000
Message-ID: <86274.c621709045@nixpkgs.nixlore.dev>
In-Reply-To: <86274@nixpkgs.nixlore.dev>
References: <86274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86274#issuecomment-621709045
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://trac.sagemath.org/ticket/29297
They comment about the failure being triggered by changing a library, so that probably was the cause.
