From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Thu, 12 Mar 2020 11:49:22 +0000
Message-ID: <82158.c598144598@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-598144598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would agree that we should not mirror every possible appimage applications in existence especially if we have them as a normal package already. However as I understand the author, it is more about improving our existing appimage infrastructure in order to support packages that we would not have otherwise at all in NixOS, since they would be too hard to package.
