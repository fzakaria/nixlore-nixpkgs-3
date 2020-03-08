From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Sun, 08 Mar 2020 11:35:28 +0000
Message-ID: <80719.c596195630@nixpkgs.nixlore.dev>
In-Reply-To: <80719@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#issuecomment-596195630
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar @7c6f434c Thank you for your detailed code reviews!

I have incorporated most suggestions and retested the binary, however
* left the git revision to be the commit hash because of Michael's auto-update concerns
* left the inherited version in the meta descriptions because of Michael's suggestion for easier auto-updated
* did not include the lua and python bindings as it seems they will be deprecated in future

Is this OK now, or should we add further modifications?
