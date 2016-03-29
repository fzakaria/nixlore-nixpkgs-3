From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Tue, 29 Mar 2016 06:06:57 +0000
Message-ID: <14237.c202727160@nixpkgs.nixlore.dev>
In-Reply-To: <14237@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#issuecomment-202727160
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've combined the packages into one as requested. I still haven't figured out how to remove the dependency on `python27Full` without removing the `sqlite3` module, though. Are there any existing examples in the repo to follow?
