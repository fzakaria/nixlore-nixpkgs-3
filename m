From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override package used by module?
Date: Fri, 08 Feb 2019 22:33:14 +0000
Message-ID: <55366.c461969989@nixpkgs.nixlore.dev>
In-Reply-To: <55366@nixpkgs.nixlore.dev>
References: <55366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55366#issuecomment-461969989
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What particularly annoys me about this approach is the need to write `removeAttrs config.nixpkgs.config [ "packageOverrides" ]`.
