From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Sat, 27 Apr 2019 00:07:55 +0000
Message-ID: <59867.c487236153@nixpkgs.nixlore.dev>
In-Reply-To: <59867@nixpkgs.nixlore.dev>
References: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867#issuecomment-487236153
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the limit is only because of the bug in `cptofs`, and I do not use this tool. The extra disk is empty with only a filesystem.
