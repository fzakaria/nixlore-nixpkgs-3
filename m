From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Sun, 10 Jun 2018 15:12:43 +0000
Message-ID: <39536.c396056793@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-396056793
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is that multihoming module ? I see your point in having  the file generated.

As for myself I use networkmanage hooks to achieve dynamic multihoming  https://github.com/NixOS/nixpkgs/pull/39142 so I would need `mode = "0644"`;
