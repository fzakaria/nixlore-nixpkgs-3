From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Tue, 04 Jun 2019 02:06:31 +0000
Message-ID: <42163.c498490963@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-498490963
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I haven't ran any tests, I just tested it in my work laptop and in a VM used to isolate the issue. I used a non-standard initrd config only for debugging, but after finding the problem I used the standard one.

The only strange thing I did was to have a LUKS2 encrypted volume, which isn't very common (or at least it wasn't at the moment I experienced the issue).

In a few days I will try to boot my system both with and without kernel crypto to check whether it is necessary or not.
