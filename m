From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reattach-to-user-namespace: fix sha
Date: Tue, 31 May 2016 21:48:57 +0000
Message-ID: <15871.c222831840@nixpkgs.nixlore.dev>
In-Reply-To: <15871@nixpkgs.nixlore.dev>
References: <15871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15871#issuecomment-222831840
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses `fetchgit` so the mismatch is likely due to https://github.com/NixOS/nixpkgs/pull/15469
