From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-storage-python
Date: Tue, 22 Jan 2019 04:14:18 +0000
Message-ID: <54261.rc249636866@nixpkgs.nixlore.dev>
In-Reply-To: <54261.rc249312574@nixpkgs.nixlore.dev>
References: <54261@nixpkgs.nixlore.dev> <54261.rc249312574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54261#discussion_r249636866
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-storage-queue/default.nix b/pkgs/development/python-modules/azure-storage-queue/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [
> +    azure-common
> +    azure-storage-common
> +  ];
> +
> +  meta = with lib; {
> +    description = "Client library for Microsoft Azure Storage services containing the queue service APIs";
> +    homepage = https://github.com/Azure/azure-storage-python/tree/master/azure-storage-file;

Done.
