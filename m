From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handling lid events
Date: Tue, 08 Sep 2015 17:52:06 +0000
Message-ID: <9725.c138647551@nixpkgs.nixlore.dev>
In-Reply-To: <9725@nixpkgs.nixlore.dev>
References: <9725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9725#issuecomment-138647551
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done without any custom code by configuring `HandleLidSwitch` in http://www.freedesktop.org/software/systemd/man/logind.conf.html, can't it?
