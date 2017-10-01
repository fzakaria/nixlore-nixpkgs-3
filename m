From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pysmbc
Date: Sun, 01 Oct 2017 23:39:13 +0000
Message-ID: <29939.c333415084@nixpkgs.nixlore.dev>
In-Reply-To: <29939@nixpkgs.nixlore.dev>
References: <29939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29939#issuecomment-333415084
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit seems to break Travis and nox review builds, e.g. at https://travis-ci.org/NixOS/nixpkgs/jobs/282048362.

The license is wrong, "gplv2" instead of gpl2 or more correctly I guess gpl2Plus, if you look at the license notices in the c files and setup.py.
