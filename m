From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mongodb: Add authentication support
Date: Tue, 21 May 2019 06:17:57 +0000
Message-ID: <36421.c494255004@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421#issuecomment-494255004
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right, ``initialRootPassword`` is enough from a technical point of view.

I am wondering a bit about discoverability though. It may not be clear that ``initialRootPassword`` also enables authentication. Or is there maybe another way to name/structure it?
