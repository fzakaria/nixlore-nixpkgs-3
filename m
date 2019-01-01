From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 22:45:10 +0000
Message-ID: <53111.c450762619@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450762619
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is `glib` and it contains the `gapplication` binary in the `bin` output (or possibly in the `dev` output on old nixpkgs).
