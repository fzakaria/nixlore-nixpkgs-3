From: "Magnap" <Magnap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCE NixOS image improvements
Date: Tue, 01 Mar 2016 08:51:09 +0000
Message-ID: <6991.c190617868@nixpkgs.nixlore.dev>
In-Reply-To: <6991@nixpkgs.nixlore.dev>
References: <6991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6991#issuecomment-190617868
X-GitHub-Login: Magnap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL used to access metadata has changed, and `google-compute-image.nix` hasn't been updated to follow. It appears that all the files mentioned in the `fetch-ssh-keys` script have changed to a single file: `http://metadata.google.internal/computeMetadata/v1/project/attributes/sshKeys`. Unfortunately, I don't know enough to fix this properly.
