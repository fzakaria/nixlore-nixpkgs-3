From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Mon, 06 Nov 2017 03:18:35 +0000
Message-ID: <30284.c342036329@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-342036329
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj @Profpatsch @ocharles @cbarrett , may I solicit your opinions on this behavior/functionality? I think it's really helpful for making Nix and Fish usable together, especially for users who are new (perhaps to both).

@yurrriq Thanks again for your help in early testing. This version will do what it's supposed to do, although for now it will ignore the nix-darwin preinit hooks because I've moved them to a more universal location in this PR (I hope `elvish` might be able to take advantage of it in the future). I'll prepare an update to nix-darwin so if this gets merged nix-darwin will be plugged in again ASAP. Feel free (but not obligated!) to try it and let me know what you think.
