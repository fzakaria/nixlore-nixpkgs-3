From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 01:48:03 +0000
Message-ID: <30284.c335657368@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335657368
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix commands are probably missing from your PATH because at the same time as your PATH isn't being set, you're manually adding back only `/run/current-system/sw/bin`, and Nix-Darwin does not install Nix to the system profile. 

Do you want to meet me on IRC or via videochat real quick? I think I need some more info from you but hashing it out here will be slow.
