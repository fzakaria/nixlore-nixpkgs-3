From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Mon, 04 Nov 2013 15:50:12 +0000
Message-ID: <1076.c27695393@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-27695393
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Now that NixOS 13.10 is released, do you want me to merge this? If so, how should I handle the newly added `config.security.initialRootPassword`? With my changes, you can already disable root logins by setting `users.extraUsers.root.password = null`.
