From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please create a new repository nixpkgs-draft for imperfect packages
Date: Tue, 20 Aug 2019 05:37:13 +0000
Message-ID: <67026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67026
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have submitted a new package in the past https://github.com/NixOS/nixpkgs/pull/60666 and the amazingly nice maintainers @teto @symphorien  @alexarice  spoon fed me the steps which will make the PR worthy of inclusion. I couldn't afford to spend any more time on the project and hence I had to leave it there. I am also on a limited data and learned only yesterday from irc user spharelite that the repo could be upto 1.8GB. While I think that the current monorepo approach is probably *the* best approach by far, and responsible for rank #1 on repology, I also think that nix makes packaging too simple and hence there might be people besides me who don't go the extra mile to make it perfect.

Two more examples of this- https://www.reddit.com/r/NixOS/comments/cq8zdj/gtick_metronome/ and https://discourse.nixos.org/t/where-to-submit-nixpkgs-patch/3735

Besides, I have two other packages, both of which are in arch official repositories and not in nixpkgs lying in my custom nix config (because I cannot afford to spend any more time).

If there were a repository which would accept draft (under a free-for-all license), I think a lot of custom packages people have built using `import <nixpkgs>`  would show up.

The repository would have a very loose structure-

1) License in root dir.

2) User created directory per project. Someone in their free time could go and take on, fix it and make it movable to nixpkgs and then delete it from there. The user created directory could have a README in a fixed format so it's easy to glance what needs to be done.

I have created a repository with points I mentioned above- see- https://github.com/srgom/nixpkgs-draft. Please feel free to copy paste stuff from it into the new repo if you agree to create one.

I don't have a discourse account so unforunately cannot discuss this idea there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67026
