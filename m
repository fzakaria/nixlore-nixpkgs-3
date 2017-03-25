From: "crocket" <crocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion of change to lib/maintainers.nix
Date: Sat, 25 Mar 2017 02:37:29 +0000
Message-ID: <24309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24309
X-GitHub-Login: crocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It currently accepts only real names with email addresses.

I propose two things.

* maintainers.nix should allow well-known pseudonyms.
  * I believe most people have reasons to avoid revealing their real government identity.
  * I feel really uncomfortable with revealing my real name online. My real name is a weakness that can be utilized by bad actors(hackers) or stalkers(Think about ex-boy friend). I don't want my real name to be floating on the public internet.
  * There are plenty of ways to stop bad actors without knowing their real names. They are going to use fake names anyway, though.
  * You can vet maintainers in pull requests without knowing their real names. Well-known pseudonyms are ok. Also, there is little or no danger of spamming.
* Other convenient communication channels than email should be allowed
  * Some people want to avoid exposing their email addresses on the public internet. Spammers will invariably scan lib/maintainers.nix.
  * For example, a github issue tracker dedicated to package maintenance could be used. Each gentoo overlay is associated with a github repository.

Those two things are important for online hygiene.
Or, it should be possible to submit a package without listing me as a designated maintainer.
If email has to be provided, it should be hidden from the general public and only accessible by a few moderators.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24309
