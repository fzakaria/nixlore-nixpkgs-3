From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Wed, 02 Oct 2019 03:28:19 +0000
Message-ID: <68628.c537319662@nixpkgs.nixlore.dev>
In-Reply-To: <68628@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#issuecomment-537319662
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rakesh4G Also this is more of an application, not a package. Maybe we should be changing it to `buildPythonApplication`? Can you try changing this PR structure to instead mimic dvc's style: https://github.com/NixOS/nixpkgs/pull/54530

Notice where the `default.nix` is placed. It's not in `python-modules`.
