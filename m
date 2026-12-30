From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku{,with-server}: use `pyprojectVersionPatchHook` instead of disabling `pythonMetadataCheckHook` completely
Date: Wed, 30 Dec 2026 02:34:44 +0000
Message-ID: <609238.c8207519745@nixpkgs.nixlore.dev>
In-Reply-To: <609238@nixpkgs.nixlore.dev>
References: <609238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609238#issuecomment-8207519745
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > breaking loads of perfectly working packages for no good reason.
> 
> see e.g. #439093 for why it was needed

I think a better solution to broken update scripts is to fix the update scripts.
