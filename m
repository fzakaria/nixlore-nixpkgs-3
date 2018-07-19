From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Thu, 19 Jul 2018 02:42:14 +0000
Message-ID: <43473.c406136660@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-406136660
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, bummer. I still suppose this error shows up earlier on, right?:

````
client1# [   13.115644] EXT4-fs error (device vda): ext4_has_uninit_itable:3111: comm mount: Inode table for bg 0 marked as needing zeroing
````
