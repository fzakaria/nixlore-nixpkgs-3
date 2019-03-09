From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Use nativeBuildInputs to specify binary build dependencies.
Date: Sat, 09 Mar 2019 16:44:17 +0000
Message-ID: <56991.c471199153@nixpkgs.nixlore.dev>
In-Reply-To: <56991@nixpkgs.nixlore.dev>
References: <56991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56991#issuecomment-471199153
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dnaq Could you share how you got CUDA support to work? If I build `pytorchWithCuda` the resulting package seems to lack CUDA support.
