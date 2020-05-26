From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 26 May 2020 16:14:22 +0000
Message-ID: <73795.c634125542@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634125542
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope you don't mind my fixing the merge conflict (can squash out the merge commit when it comes time to merge into master).

I'd like to triage this because it seems like it's affecting lots of people, especially those who are using nix on non-NixOS systems; it looks like the only controversy here is that fontconfig has lots and lots of reverse-dependencies, but is there anything actually left to do here? As @worldofpeace said, we really need to update our fontconfig..

cc @worldofpeace @jtojnar @sauyon @FRidh @thongpv87 @jonringer
