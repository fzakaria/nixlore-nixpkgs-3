From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Tue, 19 Apr 2016 09:46:03 +0000
Message-ID: <14817.c211829387@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-211829387
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, most likely. The outputs should be propagated as non-native when cross-building. I'll test my patch properly now; it will take hours of building. Then I plan to stage it together with other stuff like https://github.com/NixOS/nixpkgs/issues/14782.
