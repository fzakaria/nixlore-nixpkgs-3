From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override package used by module?
Date: Fri, 08 Feb 2019 11:58:32 +0000
Message-ID: <55366.c461780866@nixpkgs.nixlore.dev>
In-Reply-To: <55366@nixpkgs.nixlore.dev>
References: <55366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55366#issuecomment-461780866
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using overlays (or packageOverrides, as you did) is indeed the usual approach wherever there's no configurability in the module itself.
