From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd doesn't restart anymore on unit changes in 20.03
Date: Wed, 22 Apr 2020 18:12:42 +0000
Message-ID: <85800.c617943936@nixpkgs.nixlore.dev>
In-Reply-To: <85800@nixpkgs.nixlore.dev>
References: <85800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85800#issuecomment-617943936
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR seems to not only have broken `networkd` but many other services as well. We should have a closer look
