From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: 1.0.1 -> 1.1.0
Date: Sun, 22 Mar 2020 00:12:32 +0000
Message-ID: <82241.c602124325@nixpkgs.nixlore.dev>
In-Reply-To: <82241@nixpkgs.nixlore.dev>
References: <82241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82241#issuecomment-602124325
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, I did test the executable and assumed it was working correctly
>Do you know how that should be handled in future releases?

Unfortunately, I don't think there is a right answer for handling db schema changes in nixos modules; however, we could add tests to the `tpm2` module to ensure it still works as expected.
