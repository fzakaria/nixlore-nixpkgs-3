From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Fri, 04 Oct 2019 11:28:19 +0000
Message-ID: <70354.c538359253@nixpkgs.nixlore.dev>
In-Reply-To: <70354@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#issuecomment-538359253
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the tests (both runtests.py and tox) seem to fail, but only when building with nix. During the checkPhase, some files can not be accessed? I'm not sure what the tests do, though.
