From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 13.12 -> 16.01
Date: Fri, 24 Mar 2017 17:52:16 +0000
Message-ID: <24074.c289096962@nixpkgs.nixlore.dev>
In-Reply-To: <24074@nixpkgs.nixlore.dev>
References: <24074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24074#issuecomment-289096962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, *if* someone attempted a real cross-compilation and we had this incorrectly, the linking should fail IIRC, whether it's static or dynamic (stuff compiled for different targets).
