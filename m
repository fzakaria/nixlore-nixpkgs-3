From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librecad: add .desktop file and icon
Date: Mon, 22 Apr 2019 08:43:43 +0000
Message-ID: <60008.c485365512@nixpkgs.nixlore.dev>
In-Reply-To: <60008@nixpkgs.nixlore.dev>
References: <60008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60008#issuecomment-485365512
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks! I didn't check whether the icons show up but the directories are correct.

Just an optional suggestion, you could use `install -D src dest` to copy the file and create the directory at the same time.
