From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Fri, 12 Oct 2018 19:39:04 +0000
Message-ID: <48158.c429439734@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-429439734
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be a sandboxing thing. Could you try running with ```--option sandbox false```?
