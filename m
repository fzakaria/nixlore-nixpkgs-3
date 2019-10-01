From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python fix 9 broken packages
Date: Tue, 01 Oct 2019 14:26:16 +0000
Message-ID: <65023.c537061879@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023#issuecomment-537061879
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not gone unnoticed for months. It's just that we simply cannot update jsonschema because it would break too many other reverse dependencies. Now we could investigate again.
