From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lumpy, sambamba, and samblaster
Date: Sun, 23 Feb 2020 20:47:24 +0000
Message-ID: <75843.c590114170@nixpkgs.nixlore.dev>
In-Reply-To: <75843@nixpkgs.nixlore.dev>
References: <75843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75843#issuecomment-590114170
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lumpy depends on sambamba and samblaster so it makes sense to have them in one PR as lumpy would be broken if by itself. I have done similar PRs in the past without issues, are you sure you want to split them?
