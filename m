From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dodgy: init at 0.2.1
Date: Tue, 07 Jan 2020 20:35:34 +0000
Message-ID: <77255.c571759936@nixpkgs.nixlore.dev>
In-Reply-To: <77255@nixpkgs.nixlore.dev>
References: <77255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77255#issuecomment-571759936
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lol actually what dodgy found is real, a django secret key:

nixpkgs/pkgs/servers/mail/mailman/settings.py

![image](https://user-images.githubusercontent.com/47480384/71927314-3477a100-3163-11ea-91cb-319b5b714de6.png)

should I change that key for a randomly-generated-at-runtime one?
