From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 25 Jul 2017 15:15:17 +0000
Message-ID: <9415.c317771047@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-317771047
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know something I can do, as an application developer, to ensure my application works on non-NixOS? I cannot ask my client to manually patch their system, however I can do anything ugly in my code to make it work.

Do you think there is something to do with libglvnd? As far as I understood it, a package can be build with libglvnd as a pure dependency and only depend on it. At runtime, libglvnd will search for a suitable driver (I don't know how).

(This issue is really a pain, this is the only reason we still use our ten year old ubuntu machine to build ;)
