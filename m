From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxbar: init at 1.0
Date: Sat, 02 Jan 2027 14:29:10 +0000
Message-ID: <591188.c8309062729@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188#issuecomment-8309062729
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A NixOS test for this would be great. It's less friction to review bumps later and if someone opens a issue saying that something isn't working you can just add it as a regression test. Can be something simple like build a nixos config with it and see if it didn't fail to open. A simple rfc42 module for the config file it uses would be great too.

Thanks for the suggestion! I added a NixOS test that starts sxbar in an X11 session and checks that its window appears. It’s linked through passthru.tests, and all checks are passing.
