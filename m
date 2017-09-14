From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displayManager.job.logsXsession does not work like expected
Date: Thu, 14 Sep 2017 21:07:22 +0000
Message-ID: <29106.c329609230@nixpkgs.nixlore.dev>
In-Reply-To: <29106@nixpkgs.nixlore.dev>
References: <29106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29106#issuecomment-329609230
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, should it read `(cfg.displayManager.job.logsXsession && !cfg.displayManager.logToJournal)?
Do they have to be mutually exclusive at all?
