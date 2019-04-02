From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: more options
Date: Tue, 02 Apr 2019 19:30:00 +0000
Message-ID: <55706.c479161269@nixpkgs.nixlore.dev>
In-Reply-To: <55706@nixpkgs.nixlore.dev>
References: <55706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55706#issuecomment-479161269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly I'm not sure anymore if we actually want to merge this. There's the [NixOS RFC 42](https://github.com/NixOS/rfcs/pull/42) which proposes to simplify the complexity of modules by using a simple `config` attribute rather than multiple options and add several library helpers to render the config attr set in any given configuration language (or PHP in this case).
