From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: init at 2.1.2
Date: Tue, 31 Mar 2020 17:56:09 +0000
Message-ID: <83753.r384972655@nixpkgs.nixlore.dev>
In-Reply-To: <83753@nixpkgs.nixlore.dev>
References: <83753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83753#pullrequestreview-384972655
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd vote for patching all dependencies into the script (e.g. by using `wrapProgram --prefix PATH`). Also, when testing on NixOS, a so-called emoji file can't be found. Maybe a path to it should be fixed as well.
