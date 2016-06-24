From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mono44: Init at 4.4.1.0
Date: Fri, 24 Jun 2016 09:21:56 +0000
Message-ID: <16462.c228299020@nixpkgs.nixlore.dev>
In-Reply-To: <16462@nixpkgs.nixlore.dev>
References: <16462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16462#issuecomment-228299020
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra: Hm, I don't like the duplicated code. (There were no functional changes needed for 4.4, right?) Can you create a generic.nix, 4.0.nix and 4.4.nix? You can see nixops is using this method (except the versions are called "default" and "unstable", but that doesn't apply here): https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/package-management/nixops
