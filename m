From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Sat, 06 Sep 2014 12:02:14 +0000
Message-ID: <3989.c54710387@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-54710387
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impurity is wanted because all packages in nixpkgs link to /run/opengl-driver. That's because mesa is tied to video drivers of your system.
The patchelf should refer to /run/opengl-driver I guess, how are you trying to patch it?
