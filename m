From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pycharm won't start due to JVM x11 error (non-NixOS Linux)
Date: Thu, 06 Feb 2020 08:28:41 +0000
Message-ID: <78728.c582791098@nixpkgs.nixlore.dev>
In-Reply-To: <78728@nixpkgs.nixlore.dev>
References: <78728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78728#issuecomment-582791098
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could solve the issue by running ``xhost +local:`` before running Pycharm as described here https://askubuntu.com/a/1113062
