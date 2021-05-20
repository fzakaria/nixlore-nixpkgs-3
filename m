From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImageWithNixDb fails due to wrong permissions
Date: Thu, 20 May 2021 17:53:35 +0000
Message-ID: <52713.c845340532@nixpkgs.nixlore.dev>
In-Reply-To: <52713@nixpkgs.nixlore.dev>
References: <52713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52713#issuecomment-845340532
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dgarzon did you find a fix for this issue? I am encountering the same error and I've tried finding a single derivation in `contents` that appears to cause the issue, but there doesn't seem to be one. I'm having a hard time pinning down what the possible cause and solution might be.
