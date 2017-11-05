From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Sun, 05 Nov 2017 15:09:03 +0000
Message-ID: <28873.c341980034@nixpkgs.nixlore.dev>
In-Reply-To: <28873@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#issuecomment-341980034
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej, thank you very much.

Curiosity: can you elaborate on why having `environment.pathsToLink = [ "/" ];` is useful? Maybe some link? One con I see is that it may prevents you from spotting some bad packaging related bugs for some weirdly behaving apps.
