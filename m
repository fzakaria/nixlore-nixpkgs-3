From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sat, 16 Mar 2019 22:28:14 +0000
Message-ID: <57770.c473597829@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473597829
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you can think of any other Vulkan tests I can run (preferably in the Nix repositories), please let me know.

Install `vulkan-tools` . it comes with two test binaries:

```
$ vulkaninfo  # dumps a lot of info about your vulkan install. please paste this here
$ cube # runs a vulkan 3d app that rotates a cube
```
