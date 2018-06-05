From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s-tar causes evaluation errors
Date: Tue, 05 Jun 2018 11:37:42 +0000
Message-ID: <41479.c394677382@nixpkgs.nixlore.dev>
In-Reply-To: <41479@nixpkgs.nixlore.dev>
References: <41479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41479#issuecomment-394677382
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. There was no eval error on ofborg when #40771 was merged, and all hydra builds succeded until at least master 84440379bade6fc7c42b11377e0595e6c3ff7117 (6 hours ago). I'll look into it.
