From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channel hasn't updated for 14+ days
Date: Tue, 17 Nov 2015 17:00:03 +0000
Message-ID: <11097.c157432639@nixpkgs.nixlore.dev>
In-Reply-To: <11097@nixpkgs.nixlore.dev>
References: <11097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11097#issuecomment-157432639
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there's a build error in kgamma:

> Unknown CMake command "check_include_files".

Maybe some cmake update on staging or something...
