From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Few fixes for Prosody service
Date: Mon, 17 Dec 2018 00:04:44 +0000
Message-ID: <40302.c447688942@nixpkgs.nixlore.dev>
In-Reply-To: <40302@nixpkgs.nixlore.dev>
References: <40302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40302#issuecomment-447688942
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cafile fix is fine. This path is the canonical path for ca certificates on NixOS. I cherry-picked your cafile fix to master: 5a93f6149abb404e053f3759e64e93f20de312da

Closing this for now. Feel free to reopen if you still have problems with Lua 5.2.
