From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36: lack of _uuid_generate_time breaks uuid.uuid1()
Date: Thu, 17 Aug 2017 17:51:27 +0000
Message-ID: <28349.c323146345@nixpkgs.nixlore.dev>
In-Reply-To: <28349@nixpkgs.nixlore.dev>
References: <28349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28349#issuecomment-323146345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I ported this patch from 2.7, but apparently removed one line that should not have been removed
https://github.com/NixOS/nixpkgs/commit/de1b4e71c1c8be30ad4ebc2ec6005928ba6cf280#diff-a8b2767db9f18a8dde1a92bcb134c15cR47
