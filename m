From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in sudo or pam_ssh_agent_auth
Date: Tue, 31 Mar 2020 18:34:48 +0000
Message-ID: <83870.c606799369@nixpkgs.nixlore.dev>
In-Reply-To: <83870@nixpkgs.nixlore.dev>
References: <83870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83870#issuecomment-606799369
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Maybe the patch to use a not insecure openssl is the source of the issue for you https://github.com/NixOS/nixpkgs/commit/b6b3e047593dff14c871214bf5df691a8c2c23ed
