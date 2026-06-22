From: "fgrsnau" <fgrsnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers: reload fails with user namespace enabled
Date: Mon, 22 Jun 2026 19:58:21 +0000
Message-ID: <57087.c4772443806@nixpkgs.nixlore.dev>
In-Reply-To: <57087@nixpkgs.nixlore.dev>
References: <57087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57087#issuecomment-4772443806
X-GitHub-Login: fgrsnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug can be closed as the functionality of enabling user namespaces is available in nixos-26.05 (maybe even before that) via `containers.<name>.privateUsers = "pick"`.

The user namespacing works perfectly, as well as restarting or reloading the containers.
