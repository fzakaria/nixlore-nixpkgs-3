From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Wed, 16 Nov 2016 12:55:31 +0000
Message-ID: <20461.c260939458@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-260939458
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you actually make this conditional on darwin and leave it alone (i.e., still at 3.7) on that platform? I'm trying to upgrade to 3.8 right now but there are issues we've been encountering with c++ compatibility and so on.
