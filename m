From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Fri, 03 Apr 2020 11:17:20 +0000
Message-ID: <82860.c608377829@nixpkgs.nixlore.dev>
In-Reply-To: <82860@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#issuecomment-608377829
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, this is a weird one, this also happens for me. I think this may be related to https://discourse.nixos.org/t/firefox-crashes-when-opening-a-file-dialog/5323. If you are using release-19.09 of NixOS, cherry pick this commit to release-19.09 (for testing purposes) for file selection dialogs to work.

Tested this (on Ubuntu 18.04 and NixOS 19.09), works fine. Haven't had the opportunity to test the program properly with emulators and ROM creation, but can confirm that build, run and clicking around is all right.
