From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Use nativeBuildInputs to specify binary build dependencies.
Date: Fri, 08 Mar 2019 07:24:08 +0000
Message-ID: <56991.c470832398@nixpkgs.nixlore.dev>
In-Reply-To: <56991@nixpkgs.nixlore.dev>
References: <56991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56991#issuecomment-470832398
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cuda support doesn’t work with this fix. I could send a patch that makes Cuda work, but I’m not sure that the dependencies are correct (or rather, I’m pretty sure that they aren’t). In that patch the tests suite doesn’t find Cuda, but it works after installation.
