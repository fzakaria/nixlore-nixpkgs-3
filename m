From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: fix segfaults, add selinux capability
Date: Wed, 16 Nov 2016 16:51:32 +0000
Message-ID: <20305.c261002249@nixpkgs.nixlore.dev>
In-Reply-To: <20305@nixpkgs.nixlore.dev>
References: <20305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20305#issuecomment-261002249
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks darwin, which unsurprisingly does not support selinux 😄
