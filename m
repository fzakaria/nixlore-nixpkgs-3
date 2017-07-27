From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Thu, 27 Jul 2017 09:02:46 +0000
Message-ID: <27646.c318303415@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-318303415
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `leaveDotGit` makes `fetchgit` nondeterministic now (I have hash mismatches, for example). Can we get by without using it? For example in `ejabberd` I provide `fakegit` which emulates required commands without using `.git`.

P.S.: Next time when you submit such a PR please prepend a warning about being potentially hazardous to people's free time :D
