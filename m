From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm-quote-tools: 1.0.2 -> 1.0.3
Date: Thu, 09 Mar 2017 00:44:29 +0000
Message-ID: <23351.c285218099@nixpkgs.nixlore.dev>
In-Reply-To: <23351@nixpkgs.nixlore.dev>
References: <23351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23351#issuecomment-285218099
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't give error for me now

> ➜  nixpkgs git:(master) /nix/store/z1q4g895d52kxkbwrah4rgsjlxmvb15g-tpm-quote-tools-1.0.3/bin/tpm_mkaik 
> Usage: /nix/store/z1q4g895d52kxkbwrah4rgsjlxmvb15g-tpm-quote-tools-1.0.3/bin/tpm_mkaik [options] blob pubkey
> Options:
> 	-z   Use well known secret used as owner secret
> 	-u   Use TSS UNICODE encoding for passwords
> 	-h   Display command usage info
> 	-v   Display command version info
> 
> On success, creates an attestation identity key in blob
> and a DER-encoded public key in pubkey.
> ➜  nixpkgs git:(master) /nix/store/z1q4g895d52kxkbwrah4rgsjlxmvb15g-tpm-quote-tools-1.0.3/bin/tpm_mkaik -v
> TPM Quote Tools 1.0.3
