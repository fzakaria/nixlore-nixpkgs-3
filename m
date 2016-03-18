From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmatheval: init at 1.1.11
Date: Fri, 18 Mar 2016 15:07:27 +0000
Message-ID: <14011.c198401319@nixpkgs.nixlore.dev>
In-Reply-To: <14011@nixpkgs.nixlore.dev>
References: <14011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14011#issuecomment-198401319
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. My only concern is that you're checking in two rather large diffs into nixpkgs; is it possible to use `fetchpatch` or similar instead?
