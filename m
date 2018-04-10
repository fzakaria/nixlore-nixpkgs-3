From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking not working when hardened profile is enabled
Date: Tue, 10 Apr 2018 14:16:22 +0000
Message-ID: <38676.c380115357@nixpkgs.nixlore.dev>
In-Reply-To: <38676@nixpkgs.nixlore.dev>
References: <38676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38676#issuecomment-380115357
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, found the cause, was the hardened profile. Perhaps bpf is needed for virtual ethernet, will investigate some more.
