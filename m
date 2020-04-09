From: "xxxserxxx" <xxxserxxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update upstream gotop package
Date: Thu, 09 Apr 2020 21:44:03 +0000
Message-ID: <81560.c611767490@nixpkgs.nixlore.dev>
In-Reply-To: <81560@nixpkgs.nixlore.dev>
References: <81560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81560#issuecomment-611767490
X-GitHub-Login: xxxserxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I just released a (minor revision) bug-fix **tagged** "v3.5.1".  It is **not** the head of master, but it is properly tagged.

I am happy to update the hashes in the `default.nix` and issue a pull request, but I keep getting stuck.  Right now, it's complaining about being unable to verify hashes for derivations (.drv) it's building, and I can't figure out where it's getting the hashes or the correct process for updating them; the hashes that it's complaining about don't appear in the `default.nix`.

In any case, it's obviously not a simple case of updating a version and hash in a package definition and I'm missing steps.  Shall I file new tickets for every release, update this one, or do I need to become a Nix packaging expert to help?
