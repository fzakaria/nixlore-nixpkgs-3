From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minecraft-overviewer: init at 0.14.40
Date: Tue, 11 Jun 2019 08:50:09 +0000
Message-ID: <62949.c500749291@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949#issuecomment-500749291
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, same problem here. I work around the following failures by running `chmod -R u+w $mapOutputDir` after every run, but I consider this an upstream bug which I'm planning to report upstream Soon™ :)
