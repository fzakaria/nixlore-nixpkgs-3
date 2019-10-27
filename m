From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2019-02-26T19-51-46Z -> 2019-10-12T01-39-57Z
Date: Sun, 27 Oct 2019 20:10:51 +0000
Message-ID: <72024.c546729450@nixpkgs.nixlore.dev>
In-Reply-To: <72024@nixpkgs.nixlore.dev>
References: <72024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72024#issuecomment-546729450
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut The test seems to fail because of the python minio package. I don't see a direct relation but after updating the packages and adding the `future` dependency the test also passes on master now. 

/cc @peterromfeldhk as the maintainer of the python minio package
