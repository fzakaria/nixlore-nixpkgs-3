From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Tue, 13 Sep 2016 06:32:53 +0000
Message-ID: <18390.c246588147@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-246588147
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened today again during the switching to 7e273d9209c6c96acce0f3c4abff3b7ec18ca360. The issue is 100% is caused by alarm-clock-applet.
