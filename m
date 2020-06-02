From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Booting with zfs root filesystem may spuriously fail
Date: Tue, 02 Jun 2020 10:26:53 +0000
Message-ID: <25383.c637445904@nixpkgs.nixlore.dev>
In-Reply-To: <25383@nixpkgs.nixlore.dev>
References: <25383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25383#issuecomment-637445904
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it wouldn't hurt to retry mounting ZFS filesystems on stage 1 like we do for CIFS mounts. I will submit a PR.
