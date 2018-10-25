From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Thu, 25 Oct 2018 10:50:56 +0000
Message-ID: <49082.c433005083@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433005083
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that consul and vault use yarn.lock instead of  package-lock.json.  Which npm2nix isn't compatible with ... But I could try. Maybe I don't need the exact upstream versions for them.
