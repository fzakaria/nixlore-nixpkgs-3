From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: Disable Ctrl+Alt+Backspace by default
Date: Mon, 23 Nov 2015 15:48:26 +0000
Message-ID: <11228.c158974399@nixpkgs.nixlore.dev>
In-Reply-To: <11228@nixpkgs.nixlore.dev>
References: <11228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11228#issuecomment-158974399
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing was that on 15.09 Ctrl+Alt+Backspace would kill X by default. With my patch (rebased on the latest commit of 15.09), Ctrl+Alt+Backspace doesn't do anything.

With my keyboard (a Truly Ergonomic) it's very easy to accidentally hold alt because it's directly under ctrl, so a misplaced pinky finger can cause me a lot of swearing :)
