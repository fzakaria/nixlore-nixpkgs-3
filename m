From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Thu, 19 Oct 2017 19:34:24 +0000
Message-ID: <30493.c338013548@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-338013548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely. Here's someone was able to login via slim https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-275344318 
It's important not to miss `extraSessionCommands`, because many things are configured this way starting from https://github.com/swaywm/sway/wiki#input-configuration
