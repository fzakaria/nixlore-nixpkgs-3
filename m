From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awf: init at 1.3.1
Date: Wed, 17 Aug 2016 09:34:00 +0000
Message-ID: <17751.c240362220@nixpkgs.nixlore.dev>
In-Reply-To: <17751@nixpkgs.nixlore.dev>
References: <17751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17751#issuecomment-240362220
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RamKromberg, sure, i _would_ do that, but the problem is that `config.system.path` is not visible from within _packages_. It is—but only in _modules_. :smiley_cat: 

So? =)

I’d leave it as is, leaving it to the user to set their `GTK_DATA_PREFIX`.

WDYT?
