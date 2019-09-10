From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Tue, 10 Sep 2019 20:46:38 +0000
Message-ID: <68453.c530112271@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-530112271
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are adding fixes before adding the corresponding packages… It also looks like some of the generated files (like `dbus.nix`) are missing. And I think in general it is better to have `sqlite` fix in the same commit as addition (adding libraries and in the same commit adding something to help them find native dependencies is a normal workflow).
