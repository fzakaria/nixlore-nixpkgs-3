From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.34pre -> 0.91
Date: Sun, 01 Oct 2017 13:11:34 +0000
Message-ID: <28950.c333375728@nixpkgs.nixlore.dev>
In-Reply-To: <28950@nixpkgs.nixlore.dev>
References: <28950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28950#issuecomment-333375728
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out the Qt problem (mismanaged user channel was leaking) and everything's peachy again with #29790.

EDIT: now just gotta figure out why it didn't build on travis
