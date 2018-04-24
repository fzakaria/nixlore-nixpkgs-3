From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: init at 0.10.0
Date: Tue, 24 Apr 2018 12:41:40 +0000
Message-ID: <39338.c383915703@nixpkgs.nixlore.dev>
In-Reply-To: <39338@nixpkgs.nixlore.dev>
References: <39338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39338#issuecomment-383915703
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I updated the PR with your feedback.
That fixes the `UnicodeDecodeError: 'ascii' codec can't decode byte 0xe2` under python 3, but I do get a warning in NixOS: 
`/bin/sh: warning: setlocale: LC_ALL: cannot change locale (en_US.utf-8)`
