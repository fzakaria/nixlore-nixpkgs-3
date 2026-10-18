From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Sun, 18 Oct 2026 00:00:01 +0000
Message-ID: <555921.c6243451513@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#issuecomment-6243451513
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018000001.1yzpxSiUaUG_aiADX_Lmgl4aWx14tV1On71Nk2XNlv4@z>

Rebased onto current master (resolved the SPDX license-block interleave in `unwrapped.nix`, and moved to `electron_44`).

Heads-up: an auto-update to t3code 0.1.0 is pending as #575132 (merge-bot eligible). It only touches the version/hash lines in `unwrapped.nix`, so this PR should carry over cleanly once it lands — happy to rebase again then if GitHub flags it. The identifiers baked here are unchanged and still match v0.1.0's own `.env.example`.
