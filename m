From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allows to be less strict on modDirVersion
Date: Thu, 31 May 2018 01:44:55 +0000
Message-ID: <41262.c393374884@nixpkgs.nixlore.dev>
In-Reply-To: <41262@nixpkgs.nixlore.dev>
References: <41262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41262#issuecomment-393374884
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg the kernel will still be installed in ${modDirVersion} but I propose to allow some leeway regarding $actualModDirVersion, like being able to ignore the EXTRAVERSION suffix of $actualModDirVersion when comparing to $modDirVersion
