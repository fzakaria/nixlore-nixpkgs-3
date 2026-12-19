From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 26.11 -> 26.12, use goolm by default; libsignal-ffi: 0.106.1 -> 0.109.3
Date: Sat, 19 Dec 2026 17:37:49 +0000
Message-ID: <603319.rc4989091820@nixpkgs.nixlore.dev>
In-Reply-To: <603319.patch.3b14adb16cd2@nixpkgs.nixlore.dev>
References: <603319@nixpkgs.nixlore.dev> <603319.patch.3b14adb16cd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603319#discussion_r4989091820
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219173749.CHxrxm8MA6iAWmUG1isEI2oXM7Ui1pDZvwMI5bG1378@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -41,6 +41,8 @@
>    - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
>    - `nitro-tpm-attest` now exits with 75 instead of 1 on temporary failures, such as too little NV memory.
>  
> +- `mautrix-signal` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.

I'd suggest to just leave out the version, this is going to change immediately anyways.
