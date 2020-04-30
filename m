From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix doctest matrix_double_dense is_unitary
Date: Thu, 30 Apr 2020 16:44:40 +0000
Message-ID: <86274.c621970160@nixpkgs.nixlore.dev>
In-Reply-To: <86274@nixpkgs.nixlore.dev>
References: <86274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86274#issuecomment-621970160
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it is related to the blas version. We should probably figure out why #83888 changed the blas sage uses. But this works for now.

Please add the link to the trac ticket as a source comment, then this should be good to go.
