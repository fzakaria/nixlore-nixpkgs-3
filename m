From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Fri, 01 Jan 2016 02:52:27 +0000
Message-ID: <11915.c168278882@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-168278882
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am getting there, I just don't have a lot of time to invest in this right now, unfortunately.
Gradle builds fine from source on OSX, not on NixOS. It would seem that network access and/or DNS resolution are behaving differently on the two OS'. 

What do I need to do to allow for network access during the `buildPhase`?
Is there a specific `buildInput`?
