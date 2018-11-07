From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable Rust doctests on Darwin.
Date: Wed, 07 Nov 2018 14:01:10 +0000
Message-ID: <49839.c436631972@nixpkgs.nixlore.dev>
In-Reply-To: <49839@nixpkgs.nixlore.dev>
References: <49839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49839#issuecomment-436631972
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails when there are no library targets in a Rust project.
