From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sun, 25 May 2014 07:28:53 +0000
Message-ID: <2582.c44120742@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44120742
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, currently, there's no official way. If you need support for multiple
instances you should do similar as openvpn module does. I have experimental
implementation for user services on https://github.com/kiberpipa/nix-rehash,
but not anything integrated with nixos.
On May 25, 2014 1:07 AM, "Alex Berg" notifications@github.com wrote:

> I'm not sure about multiple users.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44104558
> .
