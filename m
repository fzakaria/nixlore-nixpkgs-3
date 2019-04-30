From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.2.3 -> 1.2.8
Date: Tue, 30 Apr 2019 19:36:47 +0000
Message-ID: <56390.c488086378@nixpkgs.nixlore.dev>
In-Reply-To: <56390@nixpkgs.nixlore.dev>
References: <56390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56390#issuecomment-488086378
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use Plymouth when updating offline firmware

It appears to only call into `plymouth` if it's installed (`g_find_program_in_path`).
