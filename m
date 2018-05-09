From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Wed, 09 May 2018 09:07:04 +0000
Message-ID: <39536.c387674413@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-387674413
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. This would probably make sense as a module then. It definitely should not be done by default. Or at least not until other users start complaining about the missing routing tables.
