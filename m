From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Tue, 21 Jan 2020 14:19:20 +0000
Message-ID: <72374.c576702341@nixpkgs.nixlore.dev>
In-Reply-To: <72374@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#issuecomment-576702341
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was lange währt, wird auch nicht besser.

*or will it?*

After some delays, `tpm2-pkcs11` is now finally at a `1.x.x` major version, and appears to work quite well. Also, the database format (storing the private keys in encrypted form) should hopefully now be stable. I still advise to do backups.

Apart from a few issues with my packaging, I've tested this pretty thoroughly and it appears to work just fine. I even pushed my last commit using the TPM. :tada: 

ping @Lassulus
