From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitAndTools.hubUnstable: init at 2.3.0-pre10
Date: Fri, 16 Feb 2018 15:36:53 +0000
Message-ID: <35044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35044
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Edit] The unstable version is now in a separate package. This should therefore not more be a problem to merge this PR as the changes are in a new, different package [/Edit]

I really wanted the ability to make pull-requests that follow `.github/PULL_REQUEST_TEMPLATE.md`. This feature is not released in a stable branch yet, so I updated to 2.3.0-pre10.

In the process, I refactored the build a bit to use the install script provided upstream.
This is why I decided to PR this change.

If there is strong apposition against comiting pre-release versions of hub, I will revert it to 2.2.9.

###### Motivation for this change

Refactor the build instructions:
- do not skip the fixup phase
- use upstream install script
- generate man pages

/cc @the-kenny

###### Things done

- [X] Tested using sandboxing
- Built on platform(s)
   - [X] NixOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35044
base-commit: 1d129ed65f473adffce894825d9bd410ebd91e26
