From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: investigate code containing buildEnv
Date: Wed, 20 Apr 2016 15:17:40 +0000
Message-ID: <14850.c212473530@nixpkgs.nixlore.dev>
In-Reply-To: <14850@nixpkgs.nixlore.dev>
References: <14850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14850#issuecomment-212473530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way is to pass `extraOutputsToInstall = [ "lib" .... ]` to `buildEnv`.
