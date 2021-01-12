From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 22:19:18 +0000
Message-ID: <85842.c759073712@nixpkgs.nixlore.dev>
In-Reply-To: <85842@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#issuecomment-759073712
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh one last thing: Organize the commits as:
- An initial commit for the package (with commit message "whitebophir: init at 1.7.0")
- Another commit for the NixOS module (with commit message "nixos/whitebophir: init")

(with `git rebase -i HEAD~10`)
