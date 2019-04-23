From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Tue, 23 Apr 2019 21:08:27 +0000
Message-ID: <60079.c485975358@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-485975358
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have not tested anything yet but does the error occur if you explicitly set the locale to en_US when calling protonmail, like 
`LC_ALL=en_US.UTF-8 protonmail-bridge`?
And if not, can you confirm that locales are set correctly?
