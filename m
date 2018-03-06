From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: give melpa and melpa-stable own scope
Date: Tue, 06 Mar 2018 15:39:57 +0000
Message-ID: <36345.c370822973@nixpkgs.nixlore.dev>
In-Reply-To: <36345@nixpkgs.nixlore.dev>
References: <36345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36345#issuecomment-370822973
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution to this would be to move "melpaPackages" after "melpaStablePackages" in the scope. That would just switch it so that "unstable" dependencies are always pulled in (instead of always stable dependencies as it is currently).
