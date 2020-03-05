From: "xxxserxxx" <xxxserxxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update upstream gotop package
Date: Thu, 05 Mar 2020 14:16:16 +0000
Message-ID: <81560.c595251237@nixpkgs.nixlore.dev>
In-Reply-To: <81560@nixpkgs.nixlore.dev>
References: <81560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81560#issuecomment-595251237
X-GitHub-Login: xxxserxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the comment "and version bump to the latest release (3.3.2)" would be sufficient.  Sorry about the confusion.

Versioning follows Semver. The software has a release process, and binary builds don't go out and package definitions (AUR, Homebrew, deb and rpm) are not pushed until I click the "Release" button.  As I mentioned, I'm newly assuming maintainership and am still setting things up (and dealing with several distribution channels).  Once the CI is solid, I won't push tags that aren't ready for release as that'll trigger the release process. Until then, (and it may take a couple more tags) I'd like to be able to explicitly identify the "released" version.

I did not contribute to the package file.  I tried, but Nix defeated me.  How do I add a comment about determining the correct release version?  I'm reluctant to submit a pull request, as I can't get the Nix package to work with my repo, and my changes were ineffective.
