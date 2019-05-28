From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: fix build
Date: Tue, 28 May 2019 18:40:31 +0000
Message-ID: <62117.c496639107@nixpkgs.nixlore.dev>
In-Reply-To: <62117@nixpkgs.nixlore.dev>
References: <62117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62117#issuecomment-496639107
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting - I wonder if they're picking a weird `TMPDIR` or something...

It's possible this is just showing up as a bug for us because of the sandbox that Nix runs the tests in.
