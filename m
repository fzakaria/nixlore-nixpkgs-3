From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Wed, 28 May 2014 18:50:19 +0000
Message-ID: <2278.c44449000@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-44449000
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat guessing this has something to do with Java3D being precompiled and perhaps chugging away using outdated/wrong Mesa calls? It would be helpful if you posted what machine you are on: NixOS, nvidia, what have you. Probably the correct way of solving this is to write another expression for Java3D and link/add that package. But basically I have no idea.
