From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration.pl:"reload user units" does not execute in user shell
Date: Mon, 17 Sep 2018 23:04:37 +0000
Message-ID: <46750.c422199762@nixpkgs.nixlore.dev>
In-Reply-To: <46750@nixpkgs.nixlore.dev>
References: <46750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46750#issuecomment-422199762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first of all, I'm sorry for all of your issues with the login shell due to my `su -c $user` stuff!

@etu's fix seems reasonable, do you want to file a PR? Otherwise I could do this including the testing (with several shells and your cases included)
