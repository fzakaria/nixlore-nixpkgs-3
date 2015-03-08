From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker: fails because no /var/run/docker.sock
Date: Sun, 08 Mar 2015 10:51:41 +0000
Message-ID: <6616.c77743224@nixpkgs.nixlore.dev>
In-Reply-To: <6616@nixpkgs.nixlore.dev>
References: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616#issuecomment-77743224
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved it.

The problem was that I had to re-login after my user got the "docker" group. Everything works like a charm now! 

Yaaay, running insecure apps (chromium, skype, firefox) in a container makes my life much better now!
