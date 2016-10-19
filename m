From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Wed, 19 Oct 2016 11:11:29 +0000
Message-ID: <15653.c254782986@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-254782986
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `slim` + `awesomewm` issue also occurs _sometimes_, setting XDG_RUNTIME_DIR indeed fixes the issue.
The `/etc/pam.d/slim` of @ericsagnes is equal to mine (except for store paths)
