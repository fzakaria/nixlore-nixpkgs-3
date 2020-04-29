From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix doctest matrix_double_dense is_unitary
Date: Wed, 29 Apr 2020 16:53:18 +0000
Message-ID: <86274.c621335210@nixpkgs.nixlore.dev>
In-Reply-To: <86274@nixpkgs.nixlore.dev>
References: <86274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86274#issuecomment-621335210
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat, I didn't find the time to fix that yet. Thank you.

Where is that upstream patch coming from? Please add a link to the trac ticket. I'm somewhat surprised there's an upstream fix to this, as I assumed the breakage was due to the recent blas infrastructure changes (https://github.com/NixOS/nixpkgs/pull/83888).
