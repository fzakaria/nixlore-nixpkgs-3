From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add vmtest for sudo.
Date: Tue, 14 Apr 2015 10:06:22 +0000
Message-ID: <6721.c92736283@nixpkgs.nixlore.dev>
In-Reply-To: <6721@nixpkgs.nixlore.dev>
References: <6721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6721#issuecomment-92736283
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can happen if you change permissions of some files in the store, when I did that I used nix on ubuntu and built a live-cd, then using sudo there I got the same message, if certains permissions are needed to a file I think the builder should check it?
