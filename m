From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disable verbose logging for XServer, fixes #4333
Date: Mon, 22 Dec 2014 19:43:31 +0000
Message-ID: <5346.c67880391@nixpkgs.nixlore.dev>
In-Reply-To: <5346@nixpkgs.nixlore.dev>
References: <5346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5346#issuecomment-67880391
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had the same problem with dozens of log messages per second in the X server when using Chromium. Since I like to keep an eye on my systemd journal in real-time, I had to manually remove the verbose options in my nixpkgs clone, as it was spamming the systemd journal and obscuring other more important messages.
