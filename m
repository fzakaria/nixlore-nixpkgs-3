From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkit: init at v0.4.0
Date: Tue, 06 Aug 2019 00:18:48 +0000
Message-ID: <52441.c518447730@nixpkgs.nixlore.dev>
In-Reply-To: <52441@nixpkgs.nixlore.dev>
References: <52441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52441#issuecomment-518447730
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going ahead and merge
>Seeing that it depends on either a runc or containerd backend.

The server `buildkitd` requires runc available in PATH, but that should not stop using the client `buildctl` independently
>Additionally it's using a version placeholder 0.0.0+unknown

I'm going to address this in another PR
