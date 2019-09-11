From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Wed, 11 Sep 2019 14:56:11 +0000
Message-ID: <62635.c530419195@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-530419195
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sh-3.2$ group="nixosvhds"     # target resource group
sh-3.2$ diskname="nixosDisk1" # disk name
sh-3.2$ size="50"             # disk size in GB
sh-3.2$ location="uksouth"    # (mostly unimportant due to SIG replication)
sh-3.2$ ./az.sh login
Password:
Unable to find image 'microsoft/azure-cli:latest' locally
latest: Pulling from microsoft/azure-cli











Digest: sha256:1b54c06ce907f2332d201108be5963f5e8085122502805dba9b11b0cad1d99ad
Status: Downloaded newer image for microsoft/azure-cli:latest
docker: Error response from daemon: Mounts denied: 
The path /nix
is not shared from OS X and is not known to Docker.
You can configure shared paths from Docker -> Preferences... -> File Sharing.
See https://docs.docker.com/docker-for-mac/osxfs/#namespaces for more info.
.
```
