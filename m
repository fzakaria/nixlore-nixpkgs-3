From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.secretstorage: 3.1.0 -> 3.1.1
Date: Mon, 18 Mar 2019 15:44:03 +0000
Message-ID: <57857.c473967455@nixpkgs.nixlore.dev>
In-Reply-To: <57857@nixpkgs.nixlore.dev>
References: <57857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57857#issuecomment-473967455
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only package that appears to depend on this that doesn't build after this change is bonfire, and that seems to be broken on master as well.
