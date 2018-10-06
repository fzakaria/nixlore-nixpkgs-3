From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: init at 0.24.0
Date: Sat, 06 Oct 2018 19:04:35 +0000
Message-ID: <47864.c427598621@nixpkgs.nixlore.dev>
In-Reply-To: <47864@nixpkgs.nixlore.dev>
References: <47864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47864#issuecomment-427598621
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'm with @Mic92 (just ~greping for packages that import `dpkg`/etc. should give us the list of binary packages?). 

Much better approach that I see would be to have a meta flag or something similar (which in the fashion of non-free packages someone could also disallow to install if that would be his/her desire).
