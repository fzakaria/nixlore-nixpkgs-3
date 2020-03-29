From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sun, 29 Mar 2020 22:10:58 +0000
Message-ID: <82860.c605709711@nixpkgs.nixlore.dev>
In-Reply-To: <82860@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#issuecomment-605709711
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be missing something but this seems to crash on me with most options in the gui I choose.

Yeah, this is a weird one, this also happens for me. I think this may be related to https://discourse.nixos.org/t/firefox-crashes-when-opening-a-file-dialog/5323. If you are using release-19.09 of NixOS, cherry pick this commit to release-19.09 (for testing purposes) for file selection dialogs to work.
