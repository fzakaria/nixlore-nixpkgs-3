From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable tests for wxPython40
Date: Mon, 30 Mar 2020 22:58:09 +0000
Message-ID: <75759.c606294975@nixpkgs.nixlore.dev>
In-Reply-To: <75759@nixpkgs.nixlore.dev>
References: <75759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75759#issuecomment-606294975
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests:
- filectrl_Tests.test_filectrl4 and filectrl_Tests.test_filectrl5 are heisenbuggy.
- uiaction_MouseTests , uiaction_KeyboardTests no idea why these are broken, you can see the automation doing things when these tests are run, but they seem to click the window banners - maybe they are supposed to run without decorations?
- PIImportTest.test_stc_pi not sure whats going on here
- the various drawing and graphics context problems might be xephyr/backgrounding related?

[log.txt](https://github.com/NixOS/nixpkgs/files/4405843/log.txt)
