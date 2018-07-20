From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: Fix non-executable items and Python bindings
Date: Fri, 20 Jul 2018 19:33:50 +0000
Message-ID: <43859.c406705269@nixpkgs.nixlore.dev>
In-Reply-To: <43859@nixpkgs.nixlore.dev>
References: <43859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43859#issuecomment-406705269
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`disabledIf isPy3k` can be used in case the Python 3 bindings don't function.
