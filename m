From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-app: init at git 2015/08/16
Date: Sun, 16 Aug 2015 10:15:00 +0000
Message-ID: <9277.c131519829@nixpkgs.nixlore.dev>
In-Reply-To: <9277@nixpkgs.nixlore.dev>
References: <9277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9277#issuecomment-131519829
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Xdg-App is a tool that uses OSTree to install and update runtimes and applications.

It also allows the user to start these applications in a container-like environment where they are isolated (to various degrees) from the host operating system. In particular, each application depends on a particular runtime which supplies /usr for the application.
```

Would be nice to have a similar mechanism on top of nix.
