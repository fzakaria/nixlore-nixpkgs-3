From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logstash: update and simplify to be fully compatible with new version
Date: Thu, 31 Oct 2013 14:27:57 +0000
Message-ID: <1066.c27489921@nixpkgs.nixlore.dev>
In-Reply-To: <1066@nixpkgs.nixlore.dev>
References: <1066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1066#issuecomment-27489921
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a simple test for logstash? Since this changes the public API for logstash configuration, I would say you need to add better descriptions for options.
