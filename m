From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Progress doesn't work on nixos
Date: Sat, 18 Jan 2020 06:55:41 +0000
Message-ID: <77609.c575873077@nixpkgs.nixlore.dev>
In-Reply-To: <77609@nixpkgs.nixlore.dev>
References: <77609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77609#issuecomment-575873077
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with `progress`.
Upstream: https://github.com/Xfennec/progress/pull/128
A workaround: `progress -c coreutils`.
