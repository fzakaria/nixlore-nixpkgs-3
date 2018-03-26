From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spideraok: 7.0.1 -> 7.1.0
Date: Mon, 26 Mar 2018 15:13:05 +0000
Message-ID: <37873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37873
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- 7.0.1 no longer works as per case #37629 


###### Things done
- Tested on nixos 64 bit.  Logged in with my account and backed up some files.
- Note that the spikeroak-7.0.1 build and all older versions result in a broken build or a version of spideroak that no longer communicates with the company servers.


Can this be merged to nixos-17.09 as well?  This is the current stable nixos and the spideroak there is inoperable as per case #36862.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37873
base-commit: b760158c283755e5d68a253eca0010262d0b6aa4
