From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Gazebo multi-robot simulator and dependencies to nixpkgs
Date: Sat, 20 Feb 2016 21:58:12 +0000
Message-ID: <13085.c186689711@nixpkgs.nixlore.dev>
In-Reply-To: <13085@nixpkgs.nixlore.dev>
References: <13085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13085#issuecomment-186689711
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 Why don't we start by building YARP without ace? It only strictly requires ace for Windows builds, [according to their readme](https://github.com/robotology/yarp)? Want me to give it a go?

I have a handful of other things to add, as well. I'm working on a px4 build environment (which basically works now! :triumph: ), and for that I've added a genromfs package. I also have an updated version of Bullet, required for compatibility with Gazebo. Do you think maybe I should close this PR and make a more general robotics one, or I should figure out a way to naturally separate these tools out?
