From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs implicit global configuration file is an hidden source of non reproducibility
Date: Sun, 02 Jun 2019 18:27:40 +0000
Message-ID: <62513.c498054381@nixpkgs.nixlore.dev>
In-Reply-To: <62513@nixpkgs.nixlore.dev>
References: <62513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62513#issuecomment-498054381
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

Yes, you are right, it is possible to override `config`.

However that's still a problem of discoverability and safe defaults. By default it is non hermetic and it becomes hermetic if the user is aware of the problem and think about overriding the default behavior.
