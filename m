From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default group for "normal" user
Date: Sun, 24 Dec 2017 14:33:57 +0000
Message-ID: <30427.c353787535@nixpkgs.nixlore.dev>
In-Reply-To: <30427@nixpkgs.nixlore.dev>
References: <30427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30427#issuecomment-353787535
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this can be changed in a reverse-compatible way.

Permission bit for user directories is fixed and not an issue anymore in current `17.09`.
