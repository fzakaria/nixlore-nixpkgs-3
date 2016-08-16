From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awf: init at 1.3.1
Date: Tue, 16 Aug 2016 15:33:53 +0000
Message-ID: <17751.c240140520@nixpkgs.nixlore.dev>
In-Reply-To: <17751@nixpkgs.nixlore.dev>
References: <17751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17751#issuecomment-240140520
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, hmmm, from looking at other packages, it seems that it’s the user that should have `GTK_DATA_PREFIX` set to paths with themes they want? On the other hand the GNOME and Xfce modules both set it to `config.system.path`.

What should I do?
