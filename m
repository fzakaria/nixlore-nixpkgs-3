From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Tue, 03 Dec 2019 06:00:49 +0000
Message-ID: <74893.c561012718@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-561012718
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mklSupport` attribute was chosen specifically because that's what `pytorch` happens to use; in https://github.com/NixOS/nixpkgs/pull/74894 I'm working on generalizing this across the stack so it can be consistently overlaid.
