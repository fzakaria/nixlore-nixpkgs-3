From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using docker-containers with multiple containers on the same image results in parallel redundant pulls
Date: Mon, 09 Mar 2020 02:06:56 +0000
Message-ID: <81814.c596299809@nixpkgs.nixlore.dev>
In-Reply-To: <81814@nixpkgs.nixlore.dev>
References: <81814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81814#issuecomment-596299809
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has now a PR which adds `dependsOnService` to allow arbitrary service dependencies in the containers.
