From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Tue, 08 Dec 2020 02:01:06 +0000
Message-ID: <84989.c740310502@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#issuecomment-740310502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 If you don't mind, could you re-run them with the `-vv` option added to the checkPhase command, and show me the whole output? (Sorry, I don't have access to any darwin machine)

Not necessary. `self.socket.bind(self.server_address)` is not allowed in the darwin sandbox. Just disable those tests.
