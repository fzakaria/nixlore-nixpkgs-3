From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libav: remove /bin/sh dependencies
Date: Thu, 08 Mar 2018 23:45:28 +0000
Message-ID: <36583.c371664354@nixpkgs.nixlore.dev>
In-Reply-To: <36583@nixpkgs.nixlore.dev>
References: <36583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36583#issuecomment-371664354
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash` almost certainly should be a `nativeBuildInput`
