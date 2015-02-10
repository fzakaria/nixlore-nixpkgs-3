From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Tue, 10 Feb 2015 13:36:50 +0000
Message-ID: <2563.c73699627@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-73699627
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I don't really see the use case for this change, which adds a lot of complexity (such as the whole `scopedImport` stuff). It's apparently to override Nixpkgs `lib` for module evaluation, but I can't really see where that's useful...
