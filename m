From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xonsh modules
Date: Wed, 09 Jun 2021 22:01:34 +0000
Message-ID: <75786.c858131140@nixpkgs.nixlore.dev>
In-Reply-To: <75786@nixpkgs.nixlore.dev>
References: <75786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75786#issuecomment-858131140
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm than adding package to your `$PYTHONPATH` does work. Also from inside the xonsh shell, adding my local `pip` site-packages directory to `sys.path` does work, which is not ideal. It would be nice to be able to have some sort of wrapper to add xcontrib modules more easily without clashing with NixOS philosophy.
