From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: qemu-4.1.0: 1 advisory
Date: Sat, 14 Dec 2019 20:53:35 +0000
Message-ID: <73678.c565752301@nixpkgs.nixlore.dev>
In-Reply-To: <73678@nixpkgs.nixlore.dev>
References: <73678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73678#issuecomment-565752301
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in https://git.qemu.org/?p=libslirp.git;a=commit;h=c59279437eda91841b9d26079c70b8a540d41204, which, interestingly, isn't included even in the latest qemu 4.2.0 release. However note the author of this considers it "difficult to exploit".
