From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable tests for wxPython40
Date: Mon, 30 Mar 2020 22:51:52 +0000
Message-ID: <75759.c606292965@nixpkgs.nixlore.dev>
In-Reply-To: <75759@nixpkgs.nixlore.dev>
References: <75759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75759#issuecomment-606292965
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the tests that hang might have something to do with running in these various unattended environments like a backgrounded x session or Xephyr.

There's is also an error about g-settings missing, so there should be some kind of propagated build input for that? Or should we be getting that from gtk3 already?
