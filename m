From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Wed, 18 Apr 2018 16:03:16 +0000
Message-ID: <39076.c382439711@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-382439711
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens no, on AWS, you can include an arbitrary NixOS config in userdata and the instance will configure itself to match the specified config at startup time.
