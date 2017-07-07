From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Fri, 07 Jul 2017 22:49:47 +0000
Message-ID: <27227.c313810799@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313810799
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we only want to suppress a specific error message, maybe we could find a fish-y way to do something like [this](https://stackoverflow.com/questions/2342826/how-to-pipe-stderr-and-not-stdout/15936384#15936384) and grep just for the error message we don't want. We could do this in NixOS without patching fish-foreign-env.
