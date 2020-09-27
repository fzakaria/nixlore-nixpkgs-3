From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox plugins don't work anymore
Date: Sun, 27 Sep 2020 13:39:11 +0000
Message-ID: <76943.c699636941@nixpkgs.nixlore.dev>
In-Reply-To: <76943@nixpkgs.nixlore.dev>
References: <76943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76943#issuecomment-699636941
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124: Hi, thanks for reminder about this issue. I just checked that setting `nixpkgs.config.firefox.enableAdobeFlash = true;` enables adobe flash, so this is fixed! (I'm on release-20.03 branch, commit 985047d3c9fb16bb05bc8cde7d2a1a703f670eae, which has firefox 80.0.)
