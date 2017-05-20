From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit no longer complains when rev/hash don't match
Date: Sat, 20 May 2017 09:19:20 +0000
Message-ID: <25755.c302861696@nixpkgs.nixlore.dev>
In-Reply-To: <25755@nixpkgs.nixlore.dev>
References: <25755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25755#issuecomment-302861696
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A work-around for this issue appears to be to bake `name` into the `fetchgit` derivation; this triggers a re-fetch when the version changes.
