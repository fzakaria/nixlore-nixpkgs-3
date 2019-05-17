From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devede broken on 19.03
Date: Fri, 17 May 2019 01:27:01 +0000
Message-ID: <61578.c493285373@nixpkgs.nixlore.dev>
In-Reply-To: <61578@nixpkgs.nixlore.dev>
References: <61578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61578#issuecomment-493285373
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace in this case adding `strictDeps = false;` did not fix the issue, but adding `gobject-introspection` to `buildInputs` did.
