From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-acp: 2.9.0 -> 2.17.0
Date: Wed, 23 Dec 2026 17:23:39 +0000
Message-ID: <604082.r6483834501@nixpkgs.nixlore.dev>
In-Reply-To: <604082@nixpkgs.nixlore.dev>
References: <604082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604082#pullrequestreview-6483834501
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223172339.NmPxDCWXNoJ-pXw-Q2pfjiIaBtow4U4ihMUSHHggiYo@z>

Changes requested.

Fails to build (x86_64-linux, `nixpkgs-review pr 604082`):

```
error: hash mismatch in fixed-output derivation '/nix/store/rf3231k64n9zrcpczjdz4gwvad1ijy5c-source.drv':
         specified: sha256-vXK48YJKMPNaga3/Nceybcby5qAXUkVsLL3DRxnquf8=
            got:    sha256-sJPGFvFROPs0IWZuWZFzMPTVh5WXea3BMJ0M8D+DM8M=
error: Cannot build '/nix/store/4x2lfs0h64h8b5i8phzz3qpa4pinmyqn-codex-acp-2.16.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r2s7wghlv5kq5hz4gsppnbrcxx8b4zqb-codex-acp-2.16.2
```
